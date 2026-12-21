# egui에 적용하고 확인하기

## 버전과 적용 지점

1. `Cargo.toml`과 `Cargo.lock`에서 실제 egui·eframe 버전과 feature를 찾는다. 여러 버전이 있으면 화면에서 가져오는 타입의 출처를 추적한다. 로컬 소스나 해당 버전의 문서로 패널, 앱 진입점, 테마 설정 메서드의 시그니처를 확인한다. 원본 스킬은 0.36을 기준으로 작성됐다.
2. 앱 생성자, 공통 테마, 위젯 헬퍼, 폰트 등록과 저장된 사용자 선택을 찾는다. 테마 적용은 초기화나 설정 변경 시에 하고, 한 구역만 다르게 보일 때는 `ui.scope` 등 국소 범위를 사용한다. 렌더링할 때마다 전체 스타일이나 폰트를 다시 만들지 않는다.
3. 다음 대응표를 현재 프로젝트에 맞게 적용한다. 기존 스타일의 필요한 항목만 바꾸고 테마 전환 후에도 유지되는지 확인한다.

| 설계 의도 | 구현 시 확인할 위치 |
| --- | --- |
| 본문·버튼·제목·보조 | `Style.text_styles`의 `TextStyle`별 `FontId`. 사용자 정의 항목 보존 |
| 행과 버튼 | `Style.spacing`의 `item_spacing`, `button_padding`, `interact_size` 및 실제 텍스트 높이 |
| 작업 바탕과 팝업 | `Visuals.panel_fill`, `window_fill`. 배경이 다른 패널은 해당 프레임으로 한정 |
| 입력과 위젯 상태 | `extreme_bg_color`, `widgets`의 inactive, hovered, active, open 및 noninteractive. `bg_fill`과 `weak_bg_fill` 중 실제 쓰이는 쪽 확인 |
| 오류와 링크 | `error_fg_color`, `warn_fg_color`, `hyperlink_color`. 성공처럼 직접 대응하지 않는 색은 앱 테마에 유지 |
| 선택과 기본 버튼 | `Visuals.selection`이 글자 선택에도 미치는 영향을 확인한다. 기본 버튼은 공통 헬퍼에서 배경과 전경을 묶는다 |
| 밝은·어두운 테마 | 지원하는 버전에서 `Context::style_mut_of` 등으로 각 테마 값 적용. 전역 글자색 덮어쓰기가 상태색을 가리지 않는지 검토 |

예를 들어 새 프로젝트의 테마 헬퍼에서는 다음처럼 받은 `Style`에 일부 항목만 적용할 수 있다. 프로젝트가 쓰는 egui 경로와 글꼴 패밀리에 맞춘다.

```rust
fn apply_base(style: &mut egui::Style, body: f32, gap: f32, canvas: egui::Color32) {
    for key in [egui::TextStyle::Body, egui::TextStyle::Button] {
        if let Some(font) = style.text_styles.get_mut(&key) {
            font.size = body;
        }
    }
    style.spacing.item_spacing = egui::vec2(gap, gap);
    style.visuals.panel_fill = canvas;
}
```

기본 버튼의 배경을 `Button::fill`로 고정한 뒤 hover와 pressed 색이 알아서 바뀐다고 가정하지 않는다. 기존 위젯의 상태 처리를 활용하거나 국소 스타일에서 상태별 채움과 글자색을 함께 지정한다. 커스텀 페인팅은 키보드, 접근성 이름과 역할, 비활성 동작까지 확인한다.

## 크기와 상태

- 바깥 메뉴·도구·상태 영역이 필요한 경우 먼저 배치하고 중앙에 남은 영역을 쓴다. 현재 위치의 `ui.available_width()`와 측정한 콘텐츠 최소 폭을 기준으로 열을 접는다. 논리 크기에 DPI를 다시 곱하지 않는다.
- 고정된 하단 동작과 오류 문구가 들어갈 공간을 먼저 확보한다. 나머지에 `ScrollArea`를 적용한다. 가로 스크롤이 필요한 표는 핵심 열과 선택 동작을 놓치지 않게 한다. 긴 목록은 행 높이가 일정할 때 가시 행만 그리는 방식을 고려한다.
- 정렬·필터·레이아웃 전환에도 유지될 항목 ID를 사용한다. 같은 레이블을 반복할 때 `push_id` 등으로 분리한다. 창 폭에 따라 다른 컨테이너로 이동하면 입력 포커스와 스크롤 복원이 필요한지 확인한다.
- 한글 지원은 기존 `FontDefinitions`에 필요한 폴백을 등록하고 실제 글리프를 확인한다. 입력기 조합 중인 키를 전역 단축키가 가로채지 않게 한다. 단축키는 한 곳에서 소비한다.
- 오래 걸리는 처리는 UI 스레드 밖에서 실행하고 완료 시 다시 그리기를 요청한다. 매 프레임 저장이나 네트워크 요청을 반복하지 않는다. 진행 표시와 애니메이션은 작업이 끝나면 멈추고 모션 감소 설정을 존중한다.

## 검증 순서

1. 변경 범위에 맞는 기존 빌드와 테스트를 실행한다. 프로젝트에 `egui_kittest` 또는 미리보기 도구가 있으면 우선 활용한다. 앱을 실행할 때 실제 삭제, 전송, 결제 같은 부작용은 테스트 데이터로 격리한다.
2. 변경된 화면을 최소·일반 창 크기와 지원 테마에서 확인한다. 100%와 150% 확대, 긴 한글 이름, 40% 긴 레이블, 비어 있음·로딩·오류·선택 상태 중 관련 있는 조건을 재현한다. 실제 캡처를 열어 잘림, 겹침, 버튼 밀림, 포커스와 대비를 본다.
3. Tab과 Shift+Tab 순서, Enter·Space 실행, Esc 복귀, 한글 조합 확정, 검색 결과 변경 후 선택을 확인한다. 아이콘 전용 버튼은 접근성 이름과 대체 설명을 제공한다.
4. 문제를 수정한 경우 같은 조건에서 재검사한다. 화면을 실행할 수 없으면 정적 검토나 색상 검사로 확인한 범위만 밝힌다. 리뷰 결과는 작업 차단, 사용 불편, 선택 개선 순으로 정리한다.

API 참고용 문서 — [Style](https://docs.rs/egui/latest/egui/style/struct.Style.html) · [Visuals](https://docs.rs/egui/latest/egui/style/struct.Visuals.html) · [Context](https://docs.rs/egui/latest/egui/struct.Context.html). 링크를 열 때 프로젝트 버전과 맞춰 본다.
