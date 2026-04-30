library(caret)
library(randomForest)

# 데이터 & 모델 불러오기
load("data_split.RData")
load("models.RData")

# Logistic 평가
logit_pred_prob <- predict(logit_model, test, type="response")
logit_pred <- ifelse(logit_pred_prob > 0.5, 1, 0)
confusionMatrix(as.factor(logit_pred), test$Fire.Alarm)

# SVM 평가
svm_pred <- predict(svm_model, test)
confusionMatrix(svm_pred, test$Fire.Alarm)

# RF 평가
rf_pred <- predict(rf_model, test)
confusionMatrix(rf_pred, test$Fire.Alarm)

# 중요도
varImpPlot(rf_model)