# 🔥 Fire Alarm Prediction using Sensor Data (R)

## 📌 프로젝트 소개

센서 데이터를 활용하여 화재 발생 여부를 예측하는 머신러닝 프로젝트입니다.

온도, 습도, TVOC, PM2.5 등의 환경 데이터를 기반으로
👉 **화재 감지 가능성과 주요 영향 요인을 분석**하는 것을 목표로 합니다.

---

## 🎯 문제 정의

* 센서 데이터만으로 화재를 정확히 감지할 수 있는가?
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

### ✔ 결측치 처리

* 결측치 없음 확인

### ✔ 이상치 탐지

* IQR 기반 이상치 탐지 수행
* 실제 환경 반영을 위해 제거하지 않음

### ✔ 변수 선택

* 불필요 변수 제거 (UTC, CNT)
* 주요 센서 데이터만 사용

### ✔ 스케일링

* 표준화 (center, scale)

### ✔ 데이터 분리

* Train/Test = 80:20

---

## 🤖 모델링

다양한 모델을 비교하여 성능을 평가했습니다.

* Logistic Regression
* Support Vector Machine (SVM)
* Random Forest

---

## 📈 모델 성능

| 모델                  | Accuracy |
| ------------------- | -------- |
| Logistic Regression | 약 0.89   |
| SVM                 | 약 0.98   |
| Random Forest       | 약 0.999  |

---

## ⚠️ 성능 해석 (중요)

Random Forest 모델은 99.9% 이상의 매우 높은 정확도를 보였습니다.

하지만 이는 단순히 모델이 뛰어나서라기보다
👉 **데이터 자체가 강하게 분리 가능한 구조일 가능성이 큽니다.**

### 🔎 원인 분석

* TVOC, PM2.5 등 일부 센서가 화재 여부를 강하게 설명
* 특정 환경에서 수집된 데이터
* 클래스 불균형 존재

---

## 🔬 Feature Importance

Random Forest 기반 변수 중요도 분석 결과:

* TVOC
* PM2.5
* Pressure
* Temperature

👉 공기질 변화 및 연기 발생과 직접적인 관련이 있는 변수들이 핵심 역할 수행

---

## 📊 결과 시각화

### ✔ Confusion Matrix

![confusion](results/confusion_matrix.png)

### ✔ ROC Curve

![roc](results/roc_curve.png)

### ✔ Feature Importance

![importance](results/rf_importance.png)

---

## 💡 결론

* 센서 데이터만으로 높은 정확도의 화재 감지가 가능
* 특히 공기질 관련 변수(TVOC, PM2.5)가 핵심 역할

---

## ⚠️ 한계

* 특정 환경 데이터 → 일반화 어려움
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
│   ├── preprocessing.R
│   ├── modeling.R
│   └── evaluation.R
├── data/
│   └── smoke_detection_iot.csv
├── results/
│   ├── confusion_matrix.png
│   ├── roc_curve.png
│   └── rf_importance.png
└── README.md
```

---

## 👨‍💻 개발자

* 신동휘 외 2명

---

## 🔥 한 줄 요약

👉 센서 데이터 기반 화재 감지에서, 데이터 구조 자체가 높은 예측 성능을 만들어낸 사례
