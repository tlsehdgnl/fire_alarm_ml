library(caret)
library(e1071)
library(randomForest)

# 데이터 불러오기
load("data_split.RData")

# Logistic Regression
logit_model <- glm(Fire.Alarm ~ ., data=train, family=binomial)

# SVM
svm_model <- svm(Fire.Alarm ~ ., data=train, kernel="radial")

# Random Forest
rf_model <- randomForest(Fire.Alarm ~ ., data=train, ntree=300)

# 모델 저장
save(logit_model, svm_model, rf_model, file="models.RData")