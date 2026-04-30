# 🔥 Fire Alarm Prediction using Sensor Data (R)

## 📌 프로젝트 소개

환경 센서 데이터를 활용하여 화재 발생 여부를 예측하는 머신러닝 프로젝트입니다.

온도, 습도, TVOC, PM2.5 등의 데이터를 기반으로
👉 **화재 감지 가능성과 주요 영향 요인을 분석**하는 것을 목표로 합니다.

---

## 🎯 문제 정의

* 센서 데이터만으로 화재를 정확하게 감지할 수 있는가?
* 어떤 변수들이 화재 발생에 가장 큰 영향을 미치는가?

---

## 📂 데이터 설명

* Smoke Detection IoT Dataset
* 주요 변수:

  * Temperature, Humidity
  * TVOC, eCO2
  * PM1.0, PM2.5
  * Pressure
  * Raw sensor values (H2, Ethanol)
* Target: `Fire Alarm (0 / 1)`

---

## 🔍 데이터 전처리

* 불필요 변수 제거 (UTC, CNT)
* 결측치 확인 (없음)
* IQR 기반 이상치 탐지
* 데이터 표준화 (Scaling)
* Train/Test = 80:20 분리

---

## 🤖 모델링

다양한 모델을 비교하여 성능을 분석했습니다.

* Logistic Regression
* Support Vector Machine (SVM)
* Random Forest

---

## 📊 모델 성능 비교

![model](results/model_comparison.png)

| 모델                  | Accuracy |
| ------------------- | -------- |
| Logistic Regression | ~0.89    |
| SVM                 | ~0.98    |
| Random Forest       | ~0.999   |

👉 Random Forest가 가장 높은 성능을 보였습니다.

---

## ⚠️ 과적합 검증 (핵심 분석)

Random Forest의 성능이 지나치게 높아 과적합을 의심했습니다.

이를 검증하기 위해:

* 트리 개수 감소 (`ntree = 300 → 1`)
* 모델 단순화 실험 진행

![overfit](results/overfitting_test.png)

### 🔎 결과

* 성능 변화 거의 없음

👉 **결론: 과적합이 아니라 데이터 자체가 잘 분리되는 구조**

---

## 🔬 Feature Importance

![importance](results/rf_importance.png)

### 주요 변수

* TVOC
* PM2.5
* Pressure
* Temperature

👉 공기질 변화 및 연기 발생과 직접적인 관련이 있는 변수들이
화재 감지에 중요한 역할을 수행

---

## 📊 Top Feature 분석

![top](results/top_features.png)

👉 일부 변수들이 타겟을 강하게 설명하고 있음을 확인

---

## 📈 ROC Curve

![roc](results/roc_curve.png)

### 📌 ROC Curve란?

* 모델의 분류 성능을 평가하는 그래프
* x축: False Positive Rate
* y축: True Positive Rate

### 💡 해석

* 곡선이 왼쪽 위에 가까울수록 성능이 좋음
* AUC가 높을수록 분류 능력이 뛰어남

👉 본 프로젝트에서는 높은 AUC를 보여
모델이 화재 여부를 잘 구분함을 확인

---

## 💡 결론

* 센서 데이터만으로 높은 정확도의 화재 감지 가능
* 특히 공기질 관련 변수(TVOC, PM2.5)가 핵심 역할 수행

---

## ⚠️ 한계

* 특정 환경에서 수집된 데이터 → 일반화 어려움
* 클래스 불균형 존재
* 실제 환경 적용 시 성능 저하 가능성

---

## 🚀 개선 방향

* 다양한 환경 데이터 추가
* 데이터 불균형 처리 (SMOTE 등)
* 실시간 시스템 적용

---

## 🛠 기술 스택

* R
* tidyverse
* caret
* randomForest
* e1071

---

## ▶ 실행 방법

```r
# 패키지 설치 (최초 1회)
install.packages(c("tidyverse", "caret", "e1071", "randomForest"))

# 실행
source("code/preprocessing.R")
source("code/modeling.R")
source("code/evaluation.R")
```

---

## 📁 프로젝트 구조

```
fire-alarm-ml/
├── code/
├── data/
├── results/
├── docs/
└── README.md
```

---

## 👨‍💻 개발자

* 신동휘 외 2명

---

## 🔥 한 줄 요약

👉 “높은 성능의 원인을 모델이 아닌 데이터 구조에서 분석한 머신러닝 프로젝트”
