

# Assignment "Getting and cleaning data"
# run_analysis.R
# This script performs the data cleaning steps required for the project.

library(dplyr)

# 1. Load data
features <- read.table("features.txt")
activity_labels <- read.table("activity_labels.txt")
colnames(activity_labels) <- c("id", "activity_name")

x_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

x_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")

# 2. Merge train and test sets
merged_x <- rbind(x_train, x_test)
merged_y <- rbind(y_train, y_test)
merged_subject <- rbind(subject_train, subject_test)

# 3. Name the columns of merged_x using features
colnames(merged_x) <- features$V2

# 4. Extract only the measurements on mean() and std()
mean_cols <- grepl("mean()", features$V2, fixed = TRUE)
std_cols  <- grepl("std()",  features$V2, fixed = TRUE)
mean_std <- which(mean_cols | std_cols)

merged_x <- merged_x[, mean_std]

# 5. Combine subject, activity, and measurements
merged <- cbind(
        subject = merged_subject$V1,
        activity = merged_y$V1,
        merged_x
)

# 6. Merge descriptive activity names
merged <- merge(merged, activity_labels, by.x = "activity", by.y = "id")

# Replace numeric activity with descriptive names and remove extra columns
merged$activity <- merged$activity_name
merged$activity_name <- NULL

# 7. Create final tidy dataset with average of each variable for each subject and activity
final_dataset <- merged %>%
        group_by(subject, activity) %>%
        summarise_all(mean)

# 8. Save the tidy dataset
write.table(final_dataset, "tidy_dataset.txt", row.names = FALSE)