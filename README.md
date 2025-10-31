# Bellabeat Fitness Tracker Analysis

## 📊 Project Overview
This project examines smart device usage data from Fitbit fitness trackers to identify user behavior patterns and provide data-driven insights for Bellabeat's marketing strategy. The analysis focuses on user engagement, activity patterns, and retention factors.

## 🎯 Business Task
Analyze non-Bellabeat smart device usage to understand how consumers interact with fitness trackers, and provide recommendations to help Bellabeat improve user engagement, retention, and marketing effectiveness.

## 📁 Project Structure
```
bellabeat-case-study/
│
├── data/                    # Data directory (add CSV files here)
│   └── raw/                # Place Fitbit CSV files in this folder
│
├── scripts/
│   └── bellabeat_analysis.R # Main R script for data analysis
│
├── outputs/                 # Generated outputs (charts, tables)
│   └── graphs/             # Visualization exports
│
├── bellabeat_analysis.Rproj # RStudio project file
├── README.md               # Project documentation (this file)
└── .gitignore             # Git ignore rules
```

## 🛠️ Tools & Technologies
- **R** (tidyverse, ggplot2, lubridate, dplyr)
- **RStudio** (IDE)
- **Git & GitHub** (version control)
- **Markdown** (documentation)

## 📈 Key Findings

### User Engagement Patterns
- **22% of users** dropped off within 2 months time
- **Dropped off users** tend to have more sedentary time.
  <img width="1112" height="882" alt="Users Who Dropped Off Were More Sedentary" src="https://github.com/user-attachments/assets/ac5effdd-c7ba-401e-943a-e576eec2c90b" />

### Activity Trends
- **Weekday vs Weekend**: higher activity levels on weekdays

## 💡 Business Recommendations

### For Product Development
1. **Onboarding Optimization**: Target users with sedentary lifestyles in first 2 weeks, send reminders at day 12

### For Marketing Strategy
1. **Segmented Campaigns**: Different messaging for active vs sedentary users
2. **Timing**: Push notifications during evening activity peaks, which is related to exercise summarise or performance
3. **Retention Focus**: Re-engagement campaigns for users at 2-week mark

### For User Experience
1. **Personalized Goals**: Adaptive step targets based on user behavior
2. **Progress Tracking**: Visual indicators for consistency milestones as motivation
3. **Social Features**: Weekend challenge groups for weekend activity dips

## 📈 Data Sources
- **Primary Dataset**: [Fitbit Fitness Tracker Data](https://www.kaggle.com/datasets/arashnic/fitbit) from Kaggle
- **Period**: 60 days (March-May 2016)
- **Sample Size**: 35 Fitbit users
- **Metrics**: Daily activity, steps, calories, sleep patterns, sedentary minutes

## ⚠️ Limitations
- **Small Sample**: Only 35 users may not represent broader population
- **Dated Data**: Collected in 2016 - user behaviors may have evolved 
- **Selection Bias**: Users who consent to data sharing may differ from general population

## 🔮 Future Analysis Ideas
- Integration with weather data for activity correlation
- Seasonal pattern analysis (spring vs other seasons)
- Comparison with current Bellabeat user data
- Machine learning models for churn prediction

## 📄 License
This project is for educational purposes as part of data analysis portfolio. Dataset used under Kaggle's terms of service.

## Message for readers
This is my first project, there are not much contents but I tried my best. Thank you for taking time reading it. 

---

**Last Updated**: Oct 2025  
**Status**: ✅ Complete

---

*For questions or collaboration opportunities, please open an issue or contact the author.*
