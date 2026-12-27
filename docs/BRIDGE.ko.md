# Phase 10과 Leaps in Bounds의 정의 대조

## 입력과 출처

- 저장소의 `lean/optional/`에서 원본 `OfficialDefs.lean`, `Official10.lean`, `Statements/Zarankiewicz.lean`를 읽는다. 해시가 일치하지 않으면 멈춘다.
- [Leaps in Bounds의 정의](https://github.com/daniel-munro/leaps-in-bounds/blob/fc842d169def986ba9802315521ddcd3bfbd10c3/formal/LeapsInBounds/Statements/Zarankiewicz.lean)는 2026년 12월 26일에 확인한 main의 Git 객체 `a1c79c595ccb994cd2a49c48cc47c5ef58c0925e`와 동일하다. `lean/official/`의 Lake 설정 3개도 같은 저장소의 formal에서 가져왔다. 해당 파일의 라이선스는 [라이선스 파일](../lean/official/LICENSE)에 있다.
- Lean 4.36.0, Mathlib v4.36.0을 사용한다. Mathlib 커밋은 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`이다. 실행 환경에서는 버전에 맞는 공식 master 캐시에서 필요한 의존 모듈 795개를 받아 사용했다. Mathlib 전체를 소스에서 재컴파일한 검사는 아니다.

## 재현

Lean 4.36.0의 lean과 lake, Python 3.11 이상을 사용한다. GitHub 배포본에서는 저장소 최상위에서 `python3 -B verify.py inspect`로 검증 파일을 복원하고 `cd lean`으로 이동한다. 아래 모든 명령은 `check.py`가 있는 `lean/` 폴더에서 실행한다. 첫 명령은 전체 등식을 빌드하므로 이미 work/olean에 빌드한 경우 두 번째 명령만 실행한다.

```bash
python3 -B check.py build --work work -j 1
python3 -B official/check_bridge.py . work/olean board-check --propagate
```

두 번째 명령은 별도의 새 폴더를 만들고 필요한 Mathlib 의존성을 Lake로 설치한다. 이미 캐시가 있다면 `--mathlib-cache 경로`를 추가해도 된다. 이 경로에는 Mathlib 본체의 `.lake/build/lib/lean`과 의존 패키지의 `.lake/packages/*/.lake/build/lib/lean`이 모두 있어야 한다. 이번 실행은 이 캐시 경로를 사용했다. 소스 파일이나 기존 빌드는 수정하지 않는다.

## 검사 범위

- `OfficialDefs.lean`은 중복 없는 목록과 유한집합의 금지 조건이 동치이고 두 방식으로 센 1의 수가 같음을 보인다.
- `--conditional-only`를 따로 쓰면 `Conditional10.lean`이 상한과 하한의 증명을 각각 가정해 두 변환만 검사한다. 이 예비 검사는 `Common.olean`만 준비돼 있어도 가능하다. 별도 감사 자료의 `v4/audit/official/conditional.log`는 이 범위만 다룬다.
- 전체 모드에서는 `Official10.lean`이 실제 `Exact15.olean`을 가져온다. 이어지는 `Expected10.lean`은 문제 정의를 직접 적어 양쪽 정리를 별도 인자 없이 결합한다. 전체 성공 시 마지막 줄은 `PASS Official10 and Z15BridgeAudit.certified`다. 이는 로컬 호환성 검사다. 외부 사이트에 결과를 제출하거나 사이트의 검사를 실행하지 않는다.

## 추가 결과

`--propagate`는 두 모듈을 추가한다. `Propagation.lean`은 원래 증명과 분리한 일반 삭제 정리를 증명한다. 행이 r+1개일 때 한 행씩 삭제하여 얻은 r+1개의 행렬에서 각 1은 r번씩 센다. 작은 행렬의 상한이 k라면 원래 1의 총수 W는 rW ≤ (r+1)k를 만족한다. 이 부등식과 전치를 반복하면 15×15 상한 145로부터 다음 상한들이 나온다.

| 크기 | 상한 | 정의 |
|---|---:|---|
| 15×16 | 154 | 직사각형 확장 정의 |
| 16×16 | 164 | Leaps in Bounds의 UpperBound |
| 16×17 | 174 | 직사각형 확장 정의 |
| 17×17 | 184 | Leaps in Bounds의 UpperBound |

직사각형 확장 정의가 정사각형에서 원래 정의와 동치라는 사실은 `square` 정리가 보인다. 조건부 모드에서는 `Propagation.lean`까지만 빌드한다. 전체 모드에서 `ApplyPropagation.lean`은 네 상한에 Phase 10의 `official_upper145`를 적용한다. 이는 더 큰 크기의 최댓값이나 새로운 공개 기록을 확정하지 않는다.

## 실제 제출 명제 대조와 확대 증명 파일

`check_bridge.py`의 전체 모드에 `--propagate`를 붙여 실행한 뒤 아래 명령을 `lean/` 폴더에서 각각 실행한다. 로컬 캐시를 사용하려면 첫 세 명령에도 동일한 `--mathlib-cache 경로`를 추가한다. 새 증명 파일을 내보내고 재검사하려면 `leanexport`(lean4export 3.1.0)와 `leanchecker`를 PATH에 둔다. 선택 사항인 두 번째 명령에는 `nanoda_bin`도 필요하다. [기록된 도구 정보](../lean/INPUTS.txt)를 참고한다.

```sh
python3 -B official/audit_types.py work/olean board-check
# 선택 사항. 일반 규칙을 Leanchecker와 nanoda_bin으로 검사한다.
python3 -B official/replay_rules.py work/olean board-check
python3 -B official/export_board.py work/olean board-check --replay
python3 -B official/inspect_board.py board-check/Board15.ndjson
```

- 첫 명령은 [원본 검사기](https://github.com/daniel-munro/leaps-in-bounds/blob/fc842d169def986ba9802315521ddcd3bfbd10c3/scripts/check_lean.lean)의 해시를 대조한다. 기존 main을 호출하는 대신 같은 파일에 정의된 `Cert.ofJson`, `check`, `disallowedAxioms`를 그대로 사용하는 별도 실행부로 두 정리와 오류 대조군을 검사한다. 제출 파일명, 용량, 저장소 배치와 전체 CI는 검사 대상에서 제외된다.
- 두 번째 명령은 일반적인 변환 정리와 상한 확장 규칙을 작은 증명 파일로 내보내 두 검사기로 확인한다. 여기에는 145개 상한 자체의 무조건적 증명이 들어 있지 않다.
- 세 번째는 공식 상한과 하한을 그대로 요구하는 자리에서 두 정리를 인자 없이 사용하는 `DirectType10.lean`을 빌드하고 전체 결과를 새 파일로 추출한다. `--replay`는 이 파일 전체를 Leanchecker에 넣는다. 여러 시간이 걸릴 수 있다.
- 마지막 명령은 대상 정리 16개, 상한과 하한의 타입 번호 일치, 공리 목록을 검사한다. Exact15 접두부의 일치 여부와 Board15 전체 해시는 출력만 하므로, 바이트가 달라도 이 명령의 마지막 줄은 `PASS`일 수 있다. 커널 재검사 결과는 세 번째 명령의 출력에서 확인한다.

배포본과 바이트 단위로 일치한다고 보고하려면 첫 줄의 접두부 판정이 `True`인지 확인한 뒤, 아래 명령으로 복원된 배포본과 새 파일도 직접 비교한다.

```sh
cmp proof/Board15.ndjson board-check/Board15.ndjson && echo "Board15 files are identical"
```

배포본을 검사하는 `python3 -B verify_export.py inspect`는 시작할 때 지정된 전체 해시와 일치하는지 자동으로 확인한다. 해시나 파일 비교만으로는 증명을 재검사할 수 없다.

이 소스 묶음은 직접 재현을 위한 폴더 구조다. 2026년 12월 26일의 대조 검사는 로컬에서 수행했다. 당시에는 공식 저장소의 `LeapsInBounds.Proofs` 구조에 맞춰 모든 모듈 경로를 변경하거나 온라인으로 제출하지 않았다.
