# Apps Script (anmschool 계정의 한 프로젝트에 4개 파일)

| 파일 | 하는 일 | 실행할 함수 |
|---|---|---|
| 01_setupDriveStructure.gs | ANM School 드라이브 폴더 구조 정리 (+ 진행 표시·로그 공통 함수) | setupDriveStructure |
| 02_buildAnmDb.gs | ANM_DB(교회·사람·참석·지표) 생성, 과거 통계 이관, 재초청 대상 계산 | buildAnmDb · refreshDB · mergeSameNameChurches |
| 03_term2027W.gs | 2027W 등록·재정·숙소 운영 시트, 폼 응답 5분 자동 처리 | setup2027W · syncResponses |
| 04_appApi.gs | ANM 앱 관리 시트 + 앱 API (웹 앱으로 배포) | setupApp · testApi |

이 폴더가 기준입니다. 고칠 때는 이 폴더에서만 고치고, `tools/gas-push.sh`로 구글에 올립니다.
(편집기에서 직접 고치면 다음 올리기 때 덮어써집니다.)

## 올리는 법 (clasp)
- 준비(한 번): `apps-script/.clasp.json`에 `{"scriptId":"<스크립트 ID>","rootDir":"."}` 생성 →
  `clasp login --user anmschool` (anmschool 계정으로 로그인, Apps Script API 켜기: script.google.com/home/usersettings)
- 차이 확인(안전): `tools/gas-push.sh`
- 올리기: `tools/gas-push.sh --push`
- 올린 뒤: 웹 앱(신청서 주소) 코드가 바뀐 경우에만 편집기에서 배포 > 배포 관리 > 새 버전. 트리거·스크립트 속성은 push로 바뀌지 않음.
