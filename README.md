# Library

## 프로그램

| 프로그램 | 용도 | 자료 |
| --- | --- | --- |
| [Freefall](programs/freefall/) | 화면을 보고 데스크톱 작업을 수행하는 AI 에이전트 | Windows x64 공식 다운로드 및 검증 안내 |

## 스킬

[스킬 모음](skills/)에서 필요한 스킬을 골라 사용하세요. 새 스킬은 `skills/<스킬명>/` 폴더에 `SKILL.md`와 관련 자료를 함께 넣습니다.

| 스킬 | 용도 |
| --- | --- |
| [egui-design-system](skills/egui-design-system/) | Rust egui 앱의 화면 구성, 테마 설계, UI 검토 |

### Hermes에 egui-design-system 설치하기

아래 요청을 복사해 Hermes에 붙여 넣으세요.

```text
https://github.com/ZiZon59/Library/tree/main/skills/egui-design-system
위 폴더의 egui-design-system 스킬을 Hermes에 설치해 줘.
참고 자료와 스크립트를 포함한 폴더 전체를 설치하고, 스킬 목록에 표시되는지 확인해 줘.
```

<details>
<summary>Windows에서 Codex 설치 및 업데이트</summary>

PowerShell에서 처음 한 번 실행합니다.

```powershell
git clone https://github.com/ZiZon59/Library.git
Set-Location Library
.\scripts\setup.ps1
```

이후에는 `Library` 폴더에서 다음 명령으로 업데이트합니다.

```powershell
.\scripts\update.ps1
```

[설치 스크립트](scripts/install-skills.ps1)는 각 스킬을 `$HOME\.agents\skills`에 연결합니다. 같은 이름의 기존 설치본은 건너뜁니다. 연결이 유지되도록 클론한 폴더는 같은 위치에 두세요.

</details>
