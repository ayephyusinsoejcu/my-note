# MA1580 | R Programming Study Guide

> **Pre-exam revision only.** Personal revision resource • AI-assisted • Not an authorised exam aid. Use before the test only. During the test, follow the lecturer’s rules: approved teaching-period materials and Mojeek for syntax lookup only; no AI or solution searches.

[Download the PDF](MA1580_R_Study_Guide.pdf)

## Topics

### 01 · Getting started

Dataset ကို import လုပ်ပြီး rows, columns နှင့် data types စစ်ဆေးပါ။
```r
df <- read.csv("data.csv")
# Alternatively: read.csv(file.choose())
head(df, 10); tail(df)
dim(df); nrow(df); ncol(df)
names(df); str(df); summary(df)
class(df$Score); unique(df$Gender)
getwd()
# Data structures
v <- c(1, 2, 3)
lst <- list(1, "A", TRUE)
m <- matrix(1:6, nrow = 2)

```

**Remember:** Import → read.csv(); inspect → str(); dimensions → dim().

### 02 · Cleaning & preprocessing

NA များ၊ ထပ်နေသော rows များနှင့် data type အမှားများကို စစ်ပါ။
```r
colSums(is.na(df))
sum(is.na(df)); anyNA(df)
df[is.na(df$Score), ]
# Choose removal OR imputation as appropriate
clean <- na.omit(df)
df$Score[is.na(df$Score)] <-
  median(df$Score, na.rm = TRUE)
sum(duplicated(df))
df <- unique(df)
df$Score <- as.numeric(as.character(df$Score))
df$Gender <- as.factor(df$Gender)
df$Date <- as.Date(df$Date, format = "%Y-%m-%d")
df$Name <- trimws(df$Name)

```

**Remember:** Check conversion results for new NAs. Do not remove valid outliers automatically.

### 03 · Manipulating data

လိုအပ်သော rows နှင့် columns ကို ရွေးပြီး column အသစ်များ ဖန်တီးပါ။
```r
df[1:5, ]; df[, c("Age", "Score")]
subset(df, Score >= 80 & Age > 20)
subset(df, Gender %in% c("Female", "Male"))
df <- df[order(df$Score, decreasing = TRUE), ]
head(df, 5)
df$Result <- ifelse(df$Score >= 50, "Pass", "Fail")
df$Total <- df$Price * df$Quantity
names(df)[names(df) == "Age"] <- "StudentAge"
# Combine data
rbind(df1, df2)
merge(df1, df2, by = "ID")

```

**Remember:** == compares; <- assigns; & means AND; | means OR; != means not equal.

### 04 · Grouped analysis with dplyr

အုပ်စုအလိုက် ပျမ်းမျှ၊ အရေအတွက်နှင့် summary statistics တွက်ပါ။
```r
library(dplyr)
df %>% select(Name, Score)
df %>% filter(Score >= 80)
df %>% arrange(desc(Score))
df %>% distinct()
df %>% mutate(Result = ifelse(Score >= 50, "Pass", "Fail"))
df %>% count(Gender)
df %>% group_by(Gender) %>%
  summarise(Count = n(),
            Mean = mean(Score, na.rm = TRUE),
            SD = sd(Score, na.rm = TRUE))
left_join(df1, df2, by = "ID")
inner_join(df1, df2, by = "ID")

```

**Remember:** Install packages before the test. Left join keeps all left rows; inner join keeps matches.

### 05 · Statistics & outliers

ပျမ်းမျှ၊ ပြန့်နှံ့မှုနှင့် ပုံမှန်မဟုတ်သော တန်ဖိုးများကို တွက်ချက်ပါ။
```r
x <- df$Score
mean(x, na.rm = TRUE); median(x, na.rm = TRUE)
sd(x, na.rm = TRUE); var(x, na.rm = TRUE)
min(x, na.rm = TRUE); max(x, na.rm = TRUE)
diff(range(x, na.rm = TRUE))
quantile(x, c(.25, .5, .75), na.rm = TRUE)
IQR(x, na.rm = TRUE)
f <- table(x); names(f)[f == max(f)]
prop.table(table(df$Gender)) * 100
q <- quantile(x, c(.25, .75), na.rm = TRUE)
i <- IQR(x, na.rm = TRUE)
subset(df, Score < q[1]-1.5*i | Score > q[2]+1.5*i)
# Scaling (requires nonconstant values)
(x-min(x,na.rm=TRUE))/diff(range(x,na.rm=TRUE))
as.numeric(scale(x))

```

**Remember:** IQR = Q3 - Q1. Sample variance uses n - 1. R mode() is not statistical mode.

### 06 · Visualisation

Data အမျိုးအစားအလိုက် သင့်တော်သော chart ကို ရွေးပါ။
```r
hist(df$Score, main="Score distribution", col="skyblue")
barplot(table(df$Gender), main="Gender counts")
boxplot(Score ~ Gender, data=df)
plot(df$Hours, df$Score, pch=19)
df <- df[order(df$Date), ]
plot(df$Date, df$Sales, type="l")
pie(table(df$Gender))
library(ggplot2)
ggplot(df, aes(x=Score)) + geom_histogram(bins=10)
ggplot(df, aes(x=Gender)) + geom_bar()
ggplot(df, aes(x=Hours, y=Score)) + geom_point()
ggplot(df, aes(x=Gender, y=Score)) + geom_boxplot()
ggplot(df, aes(x=Date, y=Sales)) + geom_line()
ggsave("chart.png", width=8, height=5)

```

**Remember:** Histogram = distribution; bar = categories; scatter = relationship; line = trend.

### 07 · Relationships & models

Variables နှစ်ခုကြား ဆက်နွယ်မှုနှင့် distance ကို တွက်ပါ။
```r
cor(df$Hours, df$Score, use="complete.obs")
cor(df$Hours, df$Score, method="spearman", use="complete.obs")
A <- c(2, 3); B <- c(5, 7)
sqrt(sum((A-B)^2)) # Euclidean: 5
sum(abs(A-B))     # Manhattan: 7
dist(rbind(A,B), method="euclidean")
# Optional: regression and clustering
model <- lm(Score ~ Hours, data=df)
summary(model)
predict(model, newdata=data.frame(Hours=5))
x <- na.omit(df[, c("Age", "Score")])
set.seed(123)
km <- kmeans(scale(x), centers=3, nstart=25)
km$cluster

```

**Remember:** Model topics are optional: exact Week 1–9 coverage was not verified.

### 08 · Debug, save & practise

Code ကို စစ်ဆေးပြီး R script အဖြစ် save လုပ်ပါ။
```r
?mean
args(mean)
help(read.csv)
example(hist)
# Export a dataset only if requested
write.csv(df, "cleaned_data.csv", row.names=FALSE)
# Basic programming
for (i in 1:5) print(i)
if (75 >= 50) print("Pass")
avg <- function(x, y) (x+y)/2
avg(80, 90)

```

**Remember:** Object not found: check names and run order. Missing function: load package. File error: check path.

## Practice independently

Use R’s built-in `iris` or `mtcars` dataset to practise inspecting, filtering, grouped summaries and plots. The examples above are independent snippets using illustrative column names; adapt them to your dataset.

## Scope

General foundational R revision; not verified against every Week 1–9 lecture. AI-assisted study notes, not official JCU materials.