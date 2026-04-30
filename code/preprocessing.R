# 패키지 로드
library(tidyverse)
library(caret)
library(data.table)

# 데이터 다운로드 (Colab용 → GitHub에선 제거 가능)
system("gdown --id 1tD0ajwOIiuLgr9QJ7VxjRZx3qx5nmzQg")

# 데이터 로드
df <- read.csv("smoke_detection_iot.csv")

# 불필요 변수 제거
df <- df %>% select(-UTC, -CNT)

# 변수 선택
vars <- c("Temperature.C.", "Humidity...", "TVOC.ppb.", "eCO2.ppm.",
          "Raw.H2", "Raw.Ethanol", "Pressure.hPa.", "PM1.0", "PM2.5",
          "NC0.5", "NC1.0", "NC2.5")

df <- df %>% select(all_of(vars), Fire.Alarm)

# 타겟 변수 factor 변환
df$Fire.Alarm <- as.factor(df$Fire.Alarm)

# 결측치 확인
print(table(is.na(df)))

# 이상치 확인
for (v in vars) {
  Q1 <- quantile(df[[v]], 0.25)
  Q3 <- quantile(df[[v]], 0.75)
  IQR <- Q3 - Q1
  lower <- Q1 - 1.5 * IQR
  upper <- Q3 + 1.5 * IQR
  cat(v, "이상치 개수:", sum(df[[v]] < lower | df[[v]] > upper), "\n")
}

# 스케일링
preproc <- preProcess(df[, vars], method = c("center", "scale"))
scaled_df <- predict(preproc, df[, vars])
scaled_df$Fire.Alarm <- df$Fire.Alarm

# 데이터 분리
set.seed(123)
idx <- createDataPartition(scaled_df$Fire.Alarm, p = 0.8, list = FALSE)

train <- scaled_df[idx, ]
test  <- scaled_df[-idx, ]

# 저장 (다른 파일에서 쓰기 위해)
save(train, test, file = "data_split.RData")