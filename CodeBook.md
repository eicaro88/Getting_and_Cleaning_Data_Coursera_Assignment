# *CodeBook*

This is an assignment for the course: "Getting and Cleaning Data" from Coursera John Hopkins

## **Dataset Description**

The original dataset contains measurements from the accelerometers of Samsung Galaxy S smartphones. 
The data was collected from 30 subjects performing 6 different activities:
1. WALKING  
2. WALKING_UPSTAIRS  
3. WALKING_DOWNSTAIRS  
4. SITTING  
5. STANDING  
6. LAYING  

Each row in the final tidy dataset corresponds to one **subject performing one activity**, with the values being the **average of each selected measurement** (mean() or std()) for that subject-activity combination.  

---

## Variables

| Variable       | Description                              | Unit/Notes                                      |
|----------------|------------------------------------------|------------------------------------------------|
| 1. subject     | Identifier of the subject                | NA                                             |
| 2. activity    | Name of the activity performed           | NA                                             |

The remaining variables are the **mean or standard deviation** measurements of various signals captured by the smartphone. 

Examples:

| Variable                    | Description                                                      | Unit       |
|-----------------------------|------------------------------------------------------------------|------------|
| 3. tBodyAcc-mean-X          | Mean of body acceleration signal along X-axis                    | g          |
| 4. tBodyAcc-mean-Y          | Mean of body acceleration signal along Y-axis                    | g          |
| 5. tBodyAcc-mean-Z          | Mean of body acceleration signal along Z-axis                    | g          |
| 6. tGravityAcc-std-X        | Standard deviation of gravity acceleration along X-axis          | g          |
| ...                         | ...                                                              | ...        |

*** Note:*** All variables follow the same naming convention:  
- *t* indicates time domain signals  
- *f* indicates frequency domain signals  
- *Acc* = Accelerometer, *Gyro* = Gyroscope  
- *mean()* or *std()* = mean or standard deviation  
- *X/Y/Z* = axis direction  


## **Transformations Applied**

1. **Merged the training and test datasets**  
   - Created intermediate variables with *rbind()*: 
*merged_x* (measurements)
*merged_y* (activity IDs)
*merged_subject* (subject IDs).  

   - Combined these later with *cbind()* to form *merged* dataset.

2. **Named the columns of the merged measurements**  
   - Used *features$V2* to rename columns in *merged_x*. Now the columns are:  
*tBodyAcc-mean-X*, *tBodyAcc-mean-Y*, *tBodyAcc-mean-Z*, *tBodyAcc-std-X*, *tBodyAcc-std-Y*, *tBodyAcc-std-Z*, ...

3. **Extracted only the measurements on mean() and standard deviation (std())**
   - Logical vectors *mean_cols* and *std_cols* were created with **grepl()**.  
   - Selected columns using **mean_std <- which(mean_cols | std_cols)**.
**This step reduces the dataset to only the variables that are most relevant for analysis, focusing on the mean and 
standard deviation measurements as required by the project instructions.**

4. **Combined subject, activity, and measurements into one dataset**  
   - Created *merged* with *cbind(subject = merged_subject$V1, activity = merged_y$V1, merged_x)*.
**In that order to have a dataset with the subject, the activity and finally the measurements.**

5. **Merged descriptive activity names**  
   - Merged *merged* with *activity_labels* using *merge()*.  
   - Replaced numeric *activity* with *activity_name* and removed temporary columns (*activity_name*).

6. **Created final tidy dataset with averages**  
   - Used *final_dataset <- merged %>% group_by(subject, activity) %>% summarise_all(mean)*.

7. **Saved the tidy dataset**  
   - Output file: **tidy_dataset.txt** created using *write.table(final_dataset, row.names = FALSE)*.

---

## Notes
- The final tidy dataset contains **180 rows** (30 subjects × 6 activities).  
- Columns are **all numeric** except *subject* and *activity*.  
- No duplicate column names are present.  
- This dataset is ready for further analysis, such as clustering, classification, or visualization of activity patterns.