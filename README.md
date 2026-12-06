# Customizable IronMan DataPack (v2 — Minecraft 26.3)

야생·멀티플레이 환경을 목표로 처음부터 다시 설계 중인 커스텀 아이언맨 데이터팩입니다.

- **타겟 버전**: Minecraft Java Edition **26.3** (Data Pack 포맷 `121`, Optional Resource Pack 포맷 `97.1`)
- **네임스페이스**: `prd` (`prd:ironman/...`, `prd.ironman.*`)
- **기존 1.21.3 버전 보존**: Git 태그/브랜치 `legacy/1.21.3` (`master`)

## 디렉터리 구조

```text
datapack/       # 순수 바닐라 데이터팩 (필수)
resourcepack/   # 선택적 리소스팩 (없어도 바닐라 에셋으로 동작)
scripts/        # 정적 검증(lint.mjs), zip 빌드(build.py), 헤드리스 서버 스모크 테스트(test_server.sh)
spyglass.json   # VS Code Datapack Helper Plus / Spyglass MC 26.3 설정
```

## 설계 원칙 (v2)

- **UI**: 메뉴·수치·스킬·궤도 설정은 26.3 네이티브 **Dialog UI**, 실물 갑옷·모듈 투입만 **컨테이너 UI** (하이브리드)
- **확장성**: `#prd:ironman/register` 함수 태그와 함수 ID 동적 디스패치(`prd:ironman/dispatch_skill`)로 외부 애드온 스킬 연동 지원

## 개발환경 & 명령어

사전 요구사항: **Node.js 22+**, **Python 3.12+**, **Java 25+** (MC 26.3 헤드리스 서버 실행용)

```bash
npm install          # Spyglass 정적 분석 의존성 설치
npm run lint         # 구조·JSON + Spyglass MC 26.3 정적 검증
npm run test:server  # 공식 MC 26.3 헤드리스 서버 기동 및 스모크 테스트
npm run build        # dist/에 배포용 데이터팩/리소스팩 zip 생성
npm run check        # lint + test:server + build 일괄 실행
```
