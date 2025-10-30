#case study -- bellabeat

# Title: Data analysis
# Author: Chen
# Date: 2025-06-24
# Description: Analysis Fitbit users behaviors

## install packages needed
  install.packages("tidyverse")
  install.packages("lubridate")
  install.packages("skimr")
  install.packages("ggcorrplot")

## library packages needed
  library(tidyverse)
  library(lubridate)
  library(skimr)
  library(ggcorrplot)
  library(dplyr)

## read tables needed 
  daily_activity <- read_csv("All Fitbit data/mturkfitbit_export_3.12.16-4.11.16/Fitabase Data 3.12.16-4.11.16/dailyActivity_merged.csv")
  daily_activity_1st_M <- read_csv("All Fitbit data/mturkfitbit_export_3.12.16-4.11.16/Fitabase Data 3.12.16-4.11.16/dailyActivity_merged.csv")
  daily_activity_2st_M <- read_csv("All Fitbit data/mturkfitbit_export_4.12.16-5.12.16/Fitabase Data 4.12.16-5.12.16/dailyActivity_merged.csv")
  sleep_log <- read_csv("All Fitbit data/mturkfitbit_export_4.12.16-5.12.16/Fitabase Data 4.12.16-5.12.16/sleepDay_merged.csv")
### There is no sleep day merged data for 3.12-4.12, so only one month data available
  
## combine 2 daily activity tables since there are same type of data
  combined_daily_activity <- bind_rows(daily_activity_1st_M,daily_activity_2st_M)
  
## Quick look of the combined data
  str(combined_daily_activity)
  str(daily_activity_1st_M)
  str(daily_activity_2st_M)
## Chenck for duplication after combining
  combined_daily_activity_cleaned <- combined_daily_activity %>%
    distinct(Id, ActivityDate, .keep_all = TRUE)
## Check how many rows removed
  rows_removed <- nrow(combined_daily_activity)-nrow(combined_daily_activity_cleaned)
  cat("Rows removed due to duplication:", rows_removed,"\n")
## Combined data final cleaning is done
  combined_daily_activity_finelcleaned <- combined_daily_activity_cleaned

## Combined daily activity is ready now begin to calculate the drop-off/inactive Id and possible reasons
## Load the dataset
  combined_daily_activity_finelcleaned <- mutate(combined_daily_activity_finelcleaned, ActivityDate=mdy(ActivityDate))
  
## Days that each user used
  user_engagement <- combined_daily_activity_finelcleaned %>%
    group_by(Id) %>%
    summarise(
      FirstDate=min(ActivityDate),
      LastDate=max(ActivityDate),
      TotalDays=n_distinct(ActivityDate),
      .groups="drop"
    ) %>%
    mutate(
      StudyDuration=as.numeric(LastDate-FirstDate)+1,
           Dropoffdays=if_else(TotalDays<StudyDuration,LastDate,NA)
      )
## Browse the table 
  head(user_engagement)
  
## Calculate overall dropoff rate
  dropoff_rate <- user_engagement %>%
    summarise(
      TotalUsers=n_distinct(Id),
      DroppedUsers=sum(TotalDays<StudyDuration),
      dropoff_rate=DroppedUsers/TotalUsers*100
    )
  head(dropoff_rate)
  
## Calculate daily actice users
  all_dates <- seq(min(combined_daily_activity_finelcleaned$ActivityDate),max(combined_daily_activity_finelcleaned$ActivityDate),by="day")
  daily_active_users <- map_df(all_dates,~ {
    combined_daily_activity_finelcleaned %>%
      filter(ActivityDate <= .x) %>%
      group_by(Id) %>%
      filter(ActivityDate==max(ActivityDate))%>%
      summarise(LastActivieDate=max(ActivityDate), .groups = "drop")%>%
      mutate(Date=.x)%>%
      summarise(
        Date=.x,
        ActiveUsers=sum(LastActivieDate>=.x-days(7)),
        .groups = "drop"
      )
  })
### picked 7 days as window which is more accurate 
  
  head(daily_active_users)
  
  ggplot(daily_active_users,aes(x=Date, y=ActiveUsers))+geom_line()+labs(title="Daily Active Users", x="Date", y="Users Still logging data")
  
## Analyze drop off pattern
### Time until drop off
  user_engagement %>%
    filter(TotalDays<StudyDuration) %>%
    mutate(DaysUntilDropoff=as.numeric(Dropoffdays-FirstDate))%>%
    ggplot(aes(x=DaysUntilDropoff))+geom_histogram(bins=15)+labs(title="Days until users dropoff", x= "days", y="Number of users")

### Dropoff behavior correlation
  library(readr)
  daily_intensity <- read_csv("All Fitbit data/mturkfitbit_export_4.12.16-5.12.16/Fitabase Data 4.12.16-5.12.16/dailyIntensities_merged.csv")
#### This table only availbale from April- May
  dropoff_analysis <- user_engagement %>%
    left_join(
      combined_daily_activity_finelcleaned %>%
        group_by(Id) %>%
        summarise(Avgsteps=mean(TotalSteps,na.rm = TRUE),
                  AvgSedentary = (mean(SedentaryMinutes,na.rm = TRUE)),
      by = "Id")
                )%>%
    mutate(
      TotalDays = replace_na(TotalDays,0),
      StudyDuration=replace_na(StudyDuration,0),
      Dropped=if_else(TotalDays<StudyDuration,"Yes","No")
    )
  
  ggplot(dropoff_analysis,aes(x=Dropped, y=AvgSedentary/60))+
    geom_boxplot()+labs(title="Drop-off vs. Sedentary Hours", y="Avg Sedentary Hours/Day")
  
  ggplot(dropoff_analysis, aes(x=Dropped, y=AvgSedentary/60))+
    geom_dotplot(binaxis = "y", stackdir = "center", dotsize = 0.8)+
    labs(title="Drop-off vs. Sedentary Hours", y="Avg Sedentary Hours/Day")
  
  ggplot(dropoff_analysis, aes(x = Dropped, y = AvgSedentary/60)) +
    geom_violin(alpha = 0.1) +
    geom_dotplot(binaxis = "y", stackdir = "center", dotsize = 0.6) +
    labs(title = "Sedentary Hours: Drop-off vs Active Users", 
         y = "Avg Sedentary Hours/Day")
  
  ggplot(dropoff_analysis, aes(x = Dropped, y = AvgSedentary/60)) +
    geom_jitter(width = 0.2, height = 0, alpha = 0.7, size = 3) +
    labs(title = "Sedentary Hours by User Engagement", 
         y = "Avg Sedentary Hours/Day")
  
  ggplot(dropoff_analysis, aes(x = Dropped, y = AvgSedentary/60, color = Dropped)) +
    geom_jitter(size = 3, alpha = 0.7, width = 0.2) +
    stat_summary(fun = mean, geom = "crossbar", width = 0.5, color = "black") +
    labs(title = "Users Who Dropped Off Were More Sedentary",
         subtitle = "Each dot represents one user | Black line shows group average",
         y = "Average Sedentary Hours Per Day",
         x = "Did User Drop Off?") +
    theme_minimal()
