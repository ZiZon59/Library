# Library

여러 PC에서 함께 쓰는 Codex 스킬, 프로젝트 템플릿, 코드 조각과 개발 노트를 모아 둡니다. 저장소를 한 번 클론하고 스킬을 연결하면 이후에는 업데이트 명령 하나로 새 자료와 스킬을 가져올 수 있습니다.

[빠른 시작](#빠른-시작) · [스킬 목록](#스킬-목록) · [자료 찾기](#자료-찾기) · [자료 추가](#자료-추가) · [문제 해결](#문제-해결)

## 빠른 시작

Windows에서 Git과 PowerShell 5.1 이상이 필요합니다. 스킬을 사용할 PC에는 Codex도 설치해 주세요. 회사 PC에서는 조직에서 허용한 경로와 실행 정책을 따르세요.

### 새 PC에서 처음 한 번

저장소를 계속 보관할 위치에서 PowerShell을 열고 실행합니다.

```powershell
git clone https://github.com/ZiZon59/Library.git
Set-Location Library
.\scripts\setup.ps1
```

설치 전에 연결할 경로만 보려면 `.\scripts\setup.ps1 -WhatIf`를 실행합니다. 설치 후 Codex에서 `$egui-design-system`을 입력해 확인하세요. 목록에 보이지 않으면 Codex를 다시 시작합니다.

### 다른 PC에서 올린 변경 사항 가져오기

클론한 `Library` 폴더에서 실행합니다.

```powershell
.\scripts\update.ps1
```

| 명령 | 동작 |
| --- | --- |
| [setup.ps1](scripts/setup.ps1) | 최초 설치 시 스킬 연결 스크립트를 실행합니다. |
| [install-skills.ps1](scripts/install-skills.ps1) | 네트워크 접속 없이 로컬 `skills/`에서 `SKILL.md`를 찾아 연결합니다. 여러 번 실행해도 같은 링크를 중복 생성하지 않습니다. |
| [update.ps1](scripts/update.ps1) | 작업 폴더가 깨끗한 `main`에서 `origin/main`을 fast-forward 방식으로 가져온 뒤 새 스킬도 연결합니다. 로컬 변경을 커밋하거나 푸시하지 않습니다. |

### 연결 방식

각 스킬 폴더를 [Codex의 사용자 스킬 경로](https://developers.openai.com/codex/skills/)인 `$HOME\.agents\skills\<스킬 이름>`에 연결합니다. Windows에서 심볼릭 링크를 만들 수 없으면 디렉터리 정션을 시도합니다. 템플릿이나 설정 파일은 자동으로 적용하지 않습니다.

예를 들어 `$HOME\.agents\skills\egui-design-system`은 클론 폴더의 [skills/rust/egui-design-system](skills/rust/egui-design-system)을 가리킵니다. **링크를 통해 편집해도 저장소의 파일이 변경됩니다.** 클론한 폴더는 같은 위치에 유지하세요.

세 스크립트 모두 `-Destination`으로 별도 경로를 지정할 수 있습니다. 예를 들어 `.\scripts\setup.ps1 -Destination "$HOME\LibraryTest\skills"`로 테스트할 수 있습니다. 사용자 지정 경로를 쓴다면 업데이트에도 같은 인수를 지정하세요. Codex가 탐색하는 경로 밖에 만든 테스트 링크는 자동으로 인식되지 않습니다.

## 스킬 목록

| 스킬 | 용도 | 참고 자료 |
| --- | --- | --- |
| [egui-design-system](skills/rust/egui-design-system/SKILL.md) | Rust egui·eframe 앱의 화면 설계, 구현 및 UI 검토 | [스타일 가이드](skills/rust/egui-design-system/references/styles.md) · [디자인 시스템](skills/rust/egui-design-system/references/system.md) · [egui 구현](skills/rust/egui-design-system/references/egui.md) |

### egui-design-system 사용 예시

> $egui-design-system 한글 문서를 검색하고 여러 파일에 태그를 붙이는 egui 앱을 설계해 줘. 창 너비가 620까지 줄어들 때의 배치도 보여줘.

목록 비교와 관리는 **Workspace**, 빠른 검색과 실행은 **Launcher**, 편집과 분석은 **Studio**를 기본으로 합니다. 기존 앱은 현재 디자인을 우선합니다. 각 유형에 [밝은 테마와 어두운 테마](skills/rust/egui-design-system/references/palettes.json)가 있습니다.

팔레트를 수정했다면 저장소 루트에서 Python 3.9 이상으로 색상 대비를 검사할 수 있습니다. 스킬 연결에는 Python이 필요하지 않습니다.

```powershell
python .\skills\rust\egui-design-system\scripts\check_contrast.py
```

원본 [egui-ui-design](https://github.com/gregorycarnegie/egui-agent-skills/blob/main/skills/egui-ui-design/SKILL.md)의 설계 절차를 바탕으로 확장했습니다. 배포 시 [해당 스킬의 라이선스](skills/rust/egui-design-system/LICENSE)를 함께 보존합니다.

## 자료 찾기

| 위치 | 보관하는 자료 | 하위 분류 |
| --- | --- | --- |
| [skills](skills/) | AI가 따라 할 작업 절차와 관련 리소스 | rust, python, frontend, design, common |
| [templates](templates/) | 복사해서 시작하는 프로젝트와 문서 틀 | rust/egui-starter, rust/cli-starter, python, web, documents |
| [snippets](snippets/) | 함수, 쿼리 등 작은 코드 조각 | rust, python, sql, powershell |
| [prompts](prompts/) | 반복해서 쓰는 요청문 | development, code-review, design, documentation |
| [guidelines](guidelines/) | 공통 개발 규칙 | coding-conventions, architecture, ui-ux |
| [knowledge](knowledge/) | 기술 노트, 오류 해결 기록, 참고 링크 | rust, python, git, troubleshooting, references |
| [assets](assets/) | 재사용 가능한 공용 리소스 | icons, fonts, colors, images |
| [configs](configs/) | 개인 정보가 없는 설정 예시 | codex, vscode, git |
| [scripts](scripts/) | 라이브러리 설치와 업데이트 도구 | PowerShell |

`.gitkeep`만 있는 폴더는 앞으로 자료를 추가할 자리입니다. 첫 파일을 넣을 때 해당 폴더의 `.gitkeep`을 지워도 됩니다.

## 자료 추가

1. 용도에 맞는 분류 아래에 영문 소문자와 하이픈으로 폴더를 만듭니다. 설명과 사용 예시는 한국어로 작성합니다.
2. 스킬은 `skills/<분류>/<스킬 이름>/SKILL.md`에 작성합니다. 폴더 이름과 문서의 `name`을 일치시키고 모든 분류에서 고유한 이름을 씁니다. 관련 자료와 라이선스는 스킬 폴더 안에 함께 둡니다.
3. 새 스킬을 위 목록에 추가합니다. `.\scripts\install-skills.ps1 -WhatIf`로 경로를 확인한 뒤 `.\scripts\install-skills.ps1`로 연결합니다.
4. 공개 가능한 파일만 선택해 커밋합니다. 아래는 기존 스킬을 수정한 경우의 예입니다.

```powershell
git add -- README.md skills/rust/egui-design-system
git diff --cached
git commit -m "Update egui design guidelines"
git push origin main
```

**공개 저장소입니다.** 회사 내부 자료, 고객 데이터, 비밀번호, 인증 토큰, 개인 키는 올리지 마세요. 설정은 예시 값만 사용하고 외부 자료는 재배포 조건과 출처를 확인하세요.

## 문제 해결

- **[OK]** 이미 같은 폴더에 연결되어 있습니다.
- **[SKIP]** 같은 이름의 파일·폴더 또는 기존 Codex 스킬이 있습니다. 기본 설치에서는 `$HOME\.codex\skills`도 검사합니다. `CODEX_HOME`을 지정했다면 해당 경로의 `skills`를 검사합니다. 기존 사본은 유지되며 저장소를 업데이트해도 그 사본에는 반영되지 않습니다.
- **이름 충돌** 저장소 안에 같은 폴더 이름의 스킬이 여러 개 있으면 설치를 중단합니다. 폴더와 `name`을 함께 고쳐 주세요.
- **업데이트 중단** `git status`로 브랜치와 미커밋 파일을 확인하세요. 로컬과 원격의 커밋이 갈라졌다면 차이를 확인하고 정리한 후 다시 실행하세요.
- **저장소를 이동했거나 스킬이 삭제된 경우** 설치 도구는 기존 링크를 자동 삭제하지 않습니다. `Get-ChildItem "$HOME\.agents\skills" -Force | Select-Object Name, LinkType, Target`으로 연결 대상을 확인하고, 사용하지 않는 링크만 정리한 뒤 다시 설치하세요.
