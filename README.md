#   README


Final assignment of the *Getting and Cleaning Data* course from Coursera (Johns Hopkins University).

*The goal of the project is to demonstrate the ability to collect, clean, and create a tidy dataset.*


## Project Files

This repository includes:

### **run_analysis.R**

The script that performs all data processing and produces the final tidy dataset.

### **CodeBook.md**

Documentation describing the variables, the data, and all transformations applied to clean the dataset.

### **tidy_dataset.txt**

The final tidy dataset submitted as the output of the project.

## What the Script Does

The script *run_analysis.R* performs the following steps:

- Loads the raw data
- Reads training and test datasets, features, and activity labels.
- Merges the datasets
- Combines training and test sets into a single dataset.
- Labels the dataset
- Assigns descriptive variable names using the features.txt file.
- Extracts only the measurements on the mean and standard deviation
- Keeps only the variables containing mean() or std().
- Adds descriptive activity names
- Replaces activity numeric IDs with human-readable activity names.
- Creates a tidy dataset
- For each subject and each activity, calculates the average of each variable.
- Exports the tidy dataset
- Saves the final result as tidy_dataset.txt.

## Running the Script

To run the script:

- Download the dataset from the course website.
- Extract the ZIP file.
- Place *run_analysis.R* inside the UCI HAR Dataset folder or set your working directory accordingly.

**Run:**

r```
source("run_analysis.R")
```

After running, the script will generate:

**tidy_dataset.txt** in the working directory.


## Dependencies

The script uses:

**dplyr** (for data manipulation)

Load it with:

r```
library(dplyr)
```

## Output

The final dataset:

Contains 180 rows (30 subjects × 6 activities).

Includes only averages of mean/std measurements.

Follows the tidy data principles (one observation per row, one variable per column).