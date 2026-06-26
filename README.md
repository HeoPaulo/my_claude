# my_claude

새 PC에서 Claude Code 환경을 복원하는 설정 모음.

## 포함 파일

| 파일 | 설명 |
|------|------|
| `settings.json` | 플러그인 목록, 마켓플레이스 소스, 기본 권한 |
| `settings.local.json` | 누적된 권한 허용 목록 (일부 경로 하드코딩 주의) |
| `CLAUDE.md` | 홈 디렉토리용 Claude 지시 파일 |
| `skills/` | 커스텀 스킬 4개 (build-mcpb, html-ppt, mcp-builder, ros2-architect) |

## 설치

PowerShell에서 실행:

```powershell
# 1. 이 레포 클론
git clone https://github.com/nagilvin/my_claude.git
cd my_claude

# 2. 설치 스크립트 실행
.\install.ps1
```

또는 수동으로:

```powershell
Copy-Item settings.json      "$env:USERPROFILE\.claude\settings.json"
Copy-Item settings.local.json "$env:USERPROFILE\.claude\settings.local.json"
Copy-Item CLAUDE.md           "$env:USERPROFILE\CLAUDE.md"
Copy-Item skills\*            "$env:USERPROFILE\.claude\skills\" -Recurse
```

> `settings.local.json`의 경로 하드코딩 항목은 직접 수정 필요.

플러그인 캐시는 Claude Code 첫 실행 시 자동으로 다운로드됩니다.
