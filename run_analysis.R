library(dplyr)

# Read files
  #base data
features <- read.table(
  "UCI HAR Dataset/features.txt",
  stringsAsFactors = FALSE
)

activities <- read.table(
  "UCI HAR Dataset/activity_labels.txt",
  stringsAsFactors = FALSE
)
  #Training Data
X_train <- read.table(
  "UCI HAR Dataset/train/X_train.txt"
)

y_train <- read.table(
  "UCI HAR Dataset/train/y_train.txt"
)

subject_train <- read.table(
  "UCI HAR Dataset/train/subject_train.txt"
)
  #Testing data
X_test <- read.table(
  "UCI HAR Dataset/test/X_test.txt"
)

y_test <- read.table(
  "UCI HAR Dataset/test/y_test.txt"
)

subject_test <- read.table(
  "UCI HAR Dataset/test/subject_test.txt"
)
# Merge train/test

X <- rbind(X_train, X_test)

y <- rbind(y_train, y_test)

subject <- rbind(
  subject_train,
  subject_test
)

# Add column names

names(X) <- features$V2

# Add subject/activity

data <- cbind(
  subject,
  y,
  X
)

    #Rename
names(data)[1] <- "subject"

names(data)[2] <- "activity"

# Replace activity IDs

data$activity <- factor(
  data$activity,
  levels = activities$V1,
  labels = activities$V2
)

# Extract mean/std variables

mean_std <- grep(
  "mean\\(\\)|std\\(\\)",
  names(data)
)

data <- data[, c(1,2,mean_std)]

# Clean variable names

names(data) <- gsub(
  "-",
  "_",
  names(data)
)

names(data) <- gsub(
  "\\(\\)",
  "",
  names(data)
)

# Create tidy summary dataset

tidy_data <- data %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# Save output