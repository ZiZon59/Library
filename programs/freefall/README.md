# Freefall · Windows x64

[walidboulanouar/freefall](https://github.com/walidboulanouar/freefall)은 화면을 해석해 데스크톱 작업을 수행하는 독립형 AI 에이전트입니다. 이 문서는 **v0.3.0** 기준입니다. Library에는 설치 파일이 없으며 Codex 스킬 설치 명령으로 Freefall이 설치되지 않습니다.

**[Windows x64 MSI 다운로드](https://github.com/walidboulanouar/freefall/releases/download/v0.3.0/Freefall-windows-x64.msi)** · [공식 릴리스](https://github.com/walidboulanouar/freefall/releases/tag/v0.3.0) · [공식 SHA256SUMS](https://github.com/walidboulanouar/freefall/releases/download/v0.3.0/SHA256SUMS) · [MIT 라이선스](https://github.com/walidboulanouar/freefall/blob/v0.3.0/LICENSE)

> Windows 버전은 프리뷰이며 설치 파일에 코드 서명이 없습니다. 회사 PC에서는 미서명 프로그램과 화면 캡처 도구 사용이 허용되는지 먼저 확인하세요. 보안 경고가 발생하면 사내 승인 절차를 따르세요.

## 다운로드 검증

파일 이름은 `Freefall-windows-x64.msi`, 크기는 30,965,847바이트입니다. 다운로드한 폴더에서 PowerShell로 아래 명령을 실행합니다. 설치 파일은 실행되지 않습니다.

```powershell
$file = Get-Item -LiteralPath '.\Freefall-windows-x64.msi' -ErrorAction Stop
$expected = '3d8e58fe9de50db96f83176f8855cac56ed002b3a0c885660820832f03c96da9'
$actual = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256 -ErrorAction Stop).Hash
if ($file.Length -ne 30965847 -or $actual -ne $expected) {
    throw 'File mismatch. Do not install.'
}
'Freefall v0.3.0 Windows x64 SHA-256 OK'
```

일치하면 공식 릴리스의 체크섬과 같은 파일임을 확인한 것입니다. 파일의 안전성까지 보장하지는 않습니다. 버전이 다르면 해당 버전의 공식 체크섬을 사용하세요.

## 설치와 첫 실행

1. 검증과 승인을 마친 뒤 MSI를 실행합니다. 이 패키지에는 Windows 클라이언트와 작업을 계획하는 Brain이 포함됩니다.
2. [Windows 클라이언트 안내](https://github.com/walidboulanouar/freefall/blob/v0.3.0/clients/windows/README.md)에 따라 Brain 연결을 확인합니다. `freefall-windows`를 인수 없이 실행하면 화면 전송 없이 연결만 검사합니다.
3. 처음에는 테스트 데이터가 있는 앱 한 개만 대상으로 지정합니다. 예를 들어 메모장을 열고 클라이언트 실행 경로에서 `freefall-windows --private notepad --mode dry-run --text "파일 메뉴 위치 확인"`을 사용합니다. 실제 조작을 하지 않는 모드에서도 화면이 모델에 전송될 수 있습니다. 전송 대상에 동의하기 전에 표시된 서비스 목록을 확인하세요.

## 사내 모델과 Hermes

- **모델** — [지원 모델](https://github.com/walidboulanouar/freefall/tree/v0.3.0#use-any-model)에서 Ollama, vLLM 또는 OpenAI 호환 서버를 확인하세요. 화면 해석에는 이미지 입력을 지원하는 모델을 권장합니다. 작업 계획, 음성 처리 등 각 단계의 [전송 대상](https://github.com/walidboulanouar/freefall/tree/v0.3.0#what-leaves-your-computer)을 확인하세요.
- **Hermes** — [Freefall MCP](https://github.com/walidboulanouar/freefall/tree/v0.3.0#use-it-from-other-agents-mcp)는 `freefall mcp`로 표준 입출력 서버를 제공합니다. Windows 클라이언트 명령 `freefall-windows`와 구분하세요. 설치 환경에서 `freefall mcp --help`가 동작하는지 확인한 뒤 [Hermes MCP 안내](https://hermes-agent.nousresearch.com/docs/user-guide/features/mcp)에 따라 연결하세요. Windows MSI만으로 Hermes 연동이 가능한지는 별도 확인이 필요합니다.
