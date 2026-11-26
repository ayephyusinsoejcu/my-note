# MA1580 | Independent pre-exam practice
# Data cleaning: synthetic examples, no exam questions.
df <- data.frame(id=c(1,2,2,3,4), score=c(80,NA,NA,65,90), group=c('A','B','B','A','B'))
# CSV import syntax: df <- read.csv('your_file.csv')
head(df)
str(df)
summary(df)
dim(df)
names(df)
colSums(is.na(df))
sum(duplicated(df))
df <- df[!duplicated(df), ]
# Example only: median imputation if appropriate for your data.
df$score[is.na(df$score)] <- median(df$score, na.rm=TRUE)
df$group <- as.factor(df$group)
print(df)
# Alternative: na.omit(df) removes rows with missing values.
# write.csv(df, 'cleaned.csv', row.names=FALSE)
