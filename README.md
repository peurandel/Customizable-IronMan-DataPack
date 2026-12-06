# Customizable IronMan DataPack (v2 — Minecraft 26.3)

야생·멀티플레이 환경을 목표로 처음부터 재설계한 모듈형 커스텀 아이언맨 데이터팩입니다.

- **타겟 버전**: Minecraft Java Edition **26.3** (Data Pack 포맷 `121`, Optional Resource Pack 포맷 `97.1`)
- **네임스페이스**: `prd` (`prd:ironman/...`, `prd.ironman.*`)
- **기존 1.21.3 버전 보존**: Git 태그/브랜치 `legacy/1.21.3` (`master`)

## 디렉터리 구조

```text
datapack/       # 순수 바닐라 데이터팩 (리소스팩 없이 단독 동작)
resourcepack/   # 선택적 리소스팩 (en_us / ko_kr 번역 보강)
scripts/        # 정적 검증(lint.mjs), zip 빌드(build.py), MC 26.3 헤드리스 서버 테스트(test_server.sh)
spyglass.json   # VS Code Datapack Helper Plus / Spyglass MC 26.3 설정
```

## 핵심 기능 (v2)

- **5가지 전개 모드 (`deployment_mode`)**:
  - `direct_chest` (`MK-VII`): 휴대형 즉시 착탈
  - `armory_gantry` (`MK-III`): Suit Station / Gantry 반경 내에서만 착탈 가능
  - `armor_stand_dock` (`MK-VI`): `minecraft:mannequin` Hall of Armor 도킹 거치대 (소유자 보호, 탑승/재도킹/코어 회수, **도킹 마네킹에서 파츠 원격 발진**)
  - `remote_parts_summon` (`MK-42`): 4부위 `item_display` 자율 호밍 합체 + 개별 파츠 사출/재소환 + 8초 타임아웃 안전 롤백
  - `nano_deploy` (`MK-85`): 나노입자 순차 형성 + `prd_ironman_armor:1b` 검증 환급 및 `max_nano` 클램핑
- **4축 리소스 & 파라미터화 스킬**: 에너지·발열/과열·나노·탄약 4축 핫패스(평상시 매 틱 0 매크로) + 동일 `behavior`(`raycast_beam`, `homing_missile`, `aoe_blast`)에 인스턴스별 위력·소모량 독립 설정
- **현실적 WASD 비행**: `player.input` 가감속·관성 선회, 부츠 미착용 속도 제한, `Sneak+S` 공중 해제·저속 착지 자동 해제, 벽/천장 충돌 해제, 과열 자동 해제
- **하이브리드 슈트 스테이션 & 26.3 Dialog UI**: `G` 키(`#minecraft:quick_actions`) 비-OP `/trigger` 전용 메뉴 + 단일 배럴 스테이션(`Slot 0` 코어 / `1–4` 갑옷 / `5` 스킬 / `6` 테크)
- **베로니카 궤도 위성**: 궤도 코어 보관 & 긴급 슈트 투하, 보급 포드, 궤도 이온 폭격(블록 파괴 없음), 위성 표적 스캔
- **확장성**: `#prd:ironman/register` 함수 태그 + `prd:ironman/dispatch_skill` 동적 디스패치

## 빠른 시작 (인게임 명령어)

- 슈트 프리셋 지급: `/function prd:ironman/give/mk3`, `mk6`, `mk7`, `mk42`, `mk85`
- 스테이션/모듈 지급: `/function prd:ironman/give/station`, `/function prd:ironman/give/modules`
- 퀵 메뉴: `G` 키 (`#minecraft:quick_actions`) 또는 `/trigger prd.ironman.cmd set 10`

## 개발환경 & 검증 명령어

사전 요구사항: **Node.js 22+**, **Python 3.12+**, **Java 25+** (MC 26.3 헤드리스 서버 실행용)

```bash
npm install               # Spyglass 정적 분석 의존성 설치
npm run lint -- --strict  # 구조·JSON + Spyglass MC 26.3 정적 검증
npm run test:server       # 공식 MC 26.3 헤드리스 서버 기동 및 35종 자동 어설션 테스트
npm run build             # dist/에 배포용 데이터팩/리소스팩 zip 생성
npm run check             # lint(--strict) + test:server + build 일괄 실행
```
