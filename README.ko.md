# 15×15 자란키에비치 문제의 최댓값 145

[English](README.md) · [증명 개요](docs/PROOF.md) · [검증 방법](docs/VERIFICATION.md) · [검증 기록](docs/RESULTS.md)

15×15 표의 각 칸에 0 또는 1을 쓴다. 서로 다른 네 행과 네 열을 골랐을 때 교차하는 16칸이 모두 1이면 안 된다. 행과 열은 서로 떨어져 있어도 된다.

**이 조건을 지키면서 넣을 수 있는 1은 최대 145개다.** [pinetail-a가 제출한 행렬](lean/ten/zarankiewicz-15-4-lower-145.yml)은 145개가 가능함을 보여 준다. 제출 기록에 따르면 AI 에이전트 Antigravity가 이 행렬을 찾았다. 이 저장소는 146개 이상이면 반드시 금지된 4×4가 생긴다는 Lean 4 증명을 공개하고 독립 검토를 요청한다.

2026년 12월 27일에 확인한 [Leaps in Bounds 기록](https://leapsinbounds.org/constants/zarankiewicz-15-4/)은 하한 145, 상한 147이다. 이번에 검토를 요청하는 결과는 **상한을 147에서 145로 낮추는 증명**이다.

<details>
<summary>145개를 넣은 실제 행렬 보기</summary>

![5, 8, 11, 14행이 공통으로 1을 갖는 열은 3, 7, 13열이다.](docs/witness.svg)

그림에서 왼쪽 번호가 5, 8, 11, 14인 네 행을 보자. 이 네 행에서 동시에 1인 열은 3, 7, 13열뿐이다. 이런 열이 하나라도 더 있으면 금지된 4×4가 생긴다. [하한 검산기](lean/tools/check_lower.py)는 가능한 모든 행과 열의 선택을 확인한다.

</details>

## 증명 읽기

1. [문제 정의](lean/src/Common.lean)와 [최댓값의 정의](lean/src/Max44.lean)를 확인한다.
2. 1이 146개보다 많으면 일부를 지워 146개만 남긴다. 새로 금지된 배열이 생길 수 없으므로 146개인 경우를 배제하면 충분하다.
3. 행과 열을 하나씩 지우면 남은 14×14 표에는 [선행 정리](lean/src/Public14.lean)에 따라 1이 최대 129개 있다. 따라서 두 줄을 지울 때마다 적어도 17개의 1이 사라져야 한다.
4. 이 조건을 이용해 [다섯 가지 경우](lean/src/Split.lean)로 나누고 각각 모순을 보인다. [최종 정리](lean/src/Exact15.lean)는 이 상한을 하한과 결합한다.

가장 까다로운 최대 차수 12·13 분기는 [전체 설명](docs/PHASE10_ko.md), [14×11 영역에 1이 94개 이상 남는 이유](docs/HEAVY_ko.md), [마지막 두 경우의 모순](docs/SIGNATURES_ko.md) 순으로 읽을 수 있다. Leaps in Bounds의 정의와 일치하는지는 [연결 정리](lean/optional/Official10.lean)와 [대조 방법](docs/BRIDGE.ko.md)에 정리했다.

## 직접 검증하기

Linux에서 Python 3.11 이상과 LZMA 모듈을 사용한다. 복원할 파일을 위해 여유 공간 약 400MB가 필요하다. 별도 감사 자료 없이 저장소 최상위에서 실행할 수 있다.

| 명령 | 확인 범위 |
| --- | --- |
| `python3 -B verify.py inspect` | 증명 파일 복원, 해시, 소스 목록, 대상 정리 16개, 공리 목록 |
| `python3 -B verify.py fast` | 하한 행렬과 최대 차수 12·13 분기의 유한 탐색 검산. C++20 컴파일러 필요 |
| `python3 -B verify.py replay` | 전체 증명과 공식 정의 연결부를 Lean 기본 커널로 재검사. Lean 4.36.0의 `leanchecker` 필요 |

전체 재검사는 수 시간이 걸릴 수 있다. 앞의 두 명령만 실행하면 커널 재검사는 수행되지 않는다.

## 검증 상태와 기여

기존 Leanchecker 검사에서 최종 등식과 공식 정의 연결부를 포함한 전체 증명이 통과했다. 별도 구현인 Nanoda는 일반적인 변환과 상한 확장 규칙을 검증했다. 두 전체 증명 파일의 Nanoda 검사는 완료되지 않았다. [검증 기록](docs/RESULTS.md)에서 범위와 중단 이력을 확인할 수 있다.

프로젝트 진행자가 문제를 선정하고 검증 방향을 정했다. 생성형 AI가 수학적 논증을 개발하고 Lean 증명과 검산 코드를 작성했으며, 계산 실행과 문서 작성도 맡았다. 이 증명은 [Moshe Barak과 협력자들](https://doi.org/10.5281/zenodo.25423323)의 14×14 상한과 pinetail-a가 제출한 하한 행렬을 사용한다. 세계 최초, 외부 동료 심사 통과 또는 Leaps in Bounds 등재를 주장하지 않는다.

[선행 자료와 사용 버전](docs/VERIFICATION.md#provenance) · [선행 연구 및 라이선스 고지](THIRD_PARTY_NOTICES.md)
