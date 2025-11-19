# 02230129 2IT
# Rollno 11

install.packages("readxl")
library(readxl)

data <- read.csv("C:/Users/titun/OneDrive/Desktop/02230129_2IT/titanic_data.csv")

View(data) 



install.packages("dplyr")
install.packages("psych")

library(dplyr)
library(psych)

# Queation 1
# Obtain the descriptive statistics summary of the given dataframe, focusing
# on both numeric and categorical variables.

describe(data[,sapply(data, is.numeric)])
table(data$survived)
table(data$age)
table(data$sex)
table(data$pclass)
table(data$sibsp)
table(data$parch)
table(data$fare)
table(data$embarked)
table(data$class)
table(data$who)
table(data$adult_male)
table(data$deck)
table(data$embark_town)
table(data$alive)
table(data$alone)
table(data$age_group)
table(data$survival_numeric)
table(data$has_parch)

# Descriptive statistics 
numeric_summary <- data %>% 
  select(where(is.numeric)) %>% 
  summary() 

print(numeric_summary) 

# Descriptive statistics 
categorical_summary <- data %>% 
  select(where(is.factor)) %>% 
  summarise(across(everything(), ~ list(table(.))))
print(categorical_summary)


# Question 2. Plot a histogram of the number of passengers in each class.
str(data)

install.packages("ggplot2")

library(ggplot2)

ggplot(data, aes(x = class)) +
  geom_bar(fill = "darkgreen", color = "black") +
  labs(title = "Number of Passengers in Each Class",
       x = "Class",
       y = "Number of Passengers") +
  theme_minimal()

# Question 3
# Create a histogram of passengers' ages, highlighting the number of
# passengers over 60 years old.

library(ggplot2)
library(dplyr)

data <- data %>%
  mutate(age_group = ifelse(age > 60, "Over 60", "60 and Under"))


ggplot(data, aes(x = age, fill = age_group)) +
  geom_histogram(binwidth = 5, color = "black", position = "identity") +
  scale_fill_manual(values = c("60 and Under" = "yellow", "Over 60" = "red")) +
  labs(title = "Histogram of Passengers' Ages",
       x = "Age",
       y = "Number of Passengers",
       fill = "Age Group") +
  theme_minimal()

# Question 4
# Visualize the distribution of the fare paid using a density plot.

ggplot(data, aes(x = fare)) +
  geom_density(fill = "gray") +
  labs(title = "Density Plot of Fare Paid",
       x = "Fare",
       y = "Density") +
  theme_minimal()

# Question 5. Create a bar plot showing the count of passengers who survived versus
# those who did not.
ggplot(data,aes(x=alive))+
  geom_bar(fill='skyblue')+
  labs(
    title="Survival counts",
    x="alive",
    y="count"
  )+
theme_classic()

# Question 6. Generate a pie chart representing the proportion of passengers from each
# embarkation town.

embark_counts <- data %>%
  group_by(embark_town) %>%
  summarise(count = n())

embark_counts <- embark_counts %>%
  mutate(proportion = count / sum(count))

ggplot(embark_counts, aes(x = "", y = proportion, fill = embark_town)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  scale_fill_brewer(palette = "Set3") +
  labs(title = "Proportion of Passengers by Embarkation Town",
       fill = "Embarkation Town") +
  theme_void()

# Question 7. Show the relationship between age and fare using a scatter plot, with age
# on the x-axis and fare on the y-axis.

ggplot(data, aes(x = age, y = fare)) +
  geom_point(alpha = 0.6, color = "black") +
  labs(title = "Scatter Plot of Age vs. Fare",
       x = "Age",
       y = "Fare") +
  theme_minimal()

# Question 8. Plot a line chart representing the average fare paid by class over the
# range of ages.

average_fare <- data %>%
  group_by(class, age) %>%
  summarise(average_fare = mean(fare, na.rm = TRUE), .groups = "drop")

ggplot(average_fare, aes(x = age, y = average_fare, color = class, group = class)) +
  geom_line(size = 1) +
  labs(title = "Average Fare Paid by Class Over Age",
       x = "Age",
       y = "Average Fare") +
  theme_minimal()


# Question 9. Display a bar plot comparing the survival rates of males and females.
# Calculate survival counts by gender
survival_rates <- data %>%
  group_by(sex, alive) %>%  
  summarise(count = n(), .groups = "drop") %>%
  mutate(rate = count / sum(count[sex == unique(sex)])) 

ggplot(survival_rates, aes(x = sex, y = rate, fill = alive)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Survival Rates by Gender",
       x = "Gender",
       y = "Survival Rate",
       fill = "Survival Status") +
  scale_fill_manual(values = c("no" = "darkred", "yes" = "darkgreen")) +  
  theme_minimal()


# QUestion 10. Create a stacked bar plot of passenger counts by class, segmented by
# survival status.

passenger_counts <- data %>%
  group_by(class, alive) %>% 
  summarise(count = n(), .groups = "drop")

ggplot(passenger_counts, aes(x = class, y = count, fill = alive)) +
  geom_bar(stat = "identity") +
  labs(title = "Passenger Counts by Class and Survival Status",
       x = "Class",
       y = "Number of Passengers",
       fill = "Survival Status") +
  theme_minimal()

# Question 11. Plot a side-by-side boxplot comparing fares paid by passengers who
# survived and those who did not.


ggplot(data, aes(x = alive, y = fare, fill = alive)) +  
  geom_boxplot() +
  labs(title = "Comparison of Fares Paid by Survival Status",
       x = "Survival Status",
       y = "Fare") +
  scale_fill_manual(values = c("no" = "red", "yes" = "green")) +  
  theme_minimal()


# Question 12. Visualize the correlation between the number of siblings/spouses aboard
# and the survival status using a scatter plot.


data$survival_numeric <- ifelse(data$alive == "yes", 1, 0)  

ggplot(data, aes(x = sibsp, y = survival_numeric)) +
  geom_jitter(alpha = 0.6, color = "black") +  
  labs(title = "Correlation between Siblings/Spouses Aboard and Survival Status",
       x = "Number of Siblings/Spouses Aboard",
       y = "Survival Status (1 = Survived, 0 = Did Not Survive)") +
  theme_minimal() +
  scale_y_continuous(breaks = c(0, 1), labels = c("Did Not Survive", "Survived"))


# Question 13. Create a histogram of passengers' ages, segmented by whether they had
# parents/children aboard.

data <- data %>%
  mutate(has_parch = ifelse(parch > 0, "Yes", "No"))  

ggplot(data, aes(x = age, fill = has_parch)) +
  geom_histogram(binwidth = 5, position = "identity", alpha = 0.5, color = "black") +
  labs(title = "Histogram of Passengers' Ages Segmented by Parents/Children Aboard",
       x = "Age",
       y = "Number of Passengers",
       fill = "Had Parents/Children Aboard") +
  scale_fill_manual(values = c("Yes" = "black", "No" = "orange")) +  
  theme_minimal()

#Question 14.Generate a bar plot displaying the average age of passengers in each
# class.


average_age <- data %>%
  group_by(class) %>%  
  summarise(average_age = mean(age, na.rm = TRUE), .groups = "drop")  

ggplot(average_age, aes(x = class, y = average_age, fill = class)) +
  geom_bar(stat = "identity") +
  labs(title = "Average Age of Passengers by Class",
       x = "Class",
       y = "Average Age") +
  theme_minimal() +
  scale_fill_brewer(palette = "Set2")

# Question 15.Show the distribution of passenger ages using a violin plot.


ggplot(data, aes(x = "", y = age)) +
  geom_violin(fill = "gray", color = "black") +
  labs(title = "Distribution of Passenger Ages",
       x = "Passengers",
       y = "Age") +
  theme_minimal() +
  geom_jitter(width = 0.1, alpha = 0.3, color = "red")  

# Question 16.Create a scatter plot with the fare paid on the y-axis and age on the
# x-axis, color-coded by the embarkation town.

ggplot(data, aes(x = age, y = fare, color = embark_town)) +
  geom_point(alpha = 0.6) + 
  labs(title = "Scatter Plot of Fare vs. Age",
       x = "Age",
       y = "Fare",
       color = "Embarkation Town") +
  theme_minimal() +
  scale_color_brewer(palette = "Set1")

# Question 17.Display the cumulative distribution function (CDF) of fares paid by
# passengers.

# Calculate the CDF of fares
data$cdf_fare <- ecdf(data$fare)(data$fare)
# Plotting the CDF of fares
ggplot(data, aes(x = fare, y = cdf_fare)) +
  geom_line(color = "black", size = 1) +  
  labs(title = "Cumulative Distribution Function of Fares Paid",
       x = "Fare",
       y = "Cumulative Probability") +
  theme_minimal() +
  scale_y_continuous(labels = scales::percent)

# Question 18.Create a box plot comparing ages of passengers across different
# embarkation towns.

ggplot(data, aes(x = embark_town, y = age)) +
  geom_boxplot(fill = "lightblue", color = "black") +
  labs(title = "Box Plot of Passenger Ages by Embarkation Town",
       x = "Embarkation Town",
       y = "Age") +
  theme_minimal()

# Question 19.Generate a line chart of the total number of passengers who survived
# over time (if considering a time component). 
data <- data %>% arrange (age)
survival_counts <- data %>%
  filter(survived == 1) %>%
  group_by(age) %>%
  summarise(total_survived = n())

ggplot(survival_counts, aes(x=age, y=total_survived)) +
  geom_line(color = "blue") +
  labs(title = "Total Survivors Over Age (Assuming Chronological Order)",
       x= "Age(Arbitary Units)",
       y= "Total Survivours")



# Question 20.Visualize the relationship between survival and the number of
# siblings/spouses aboard using a grouped bar chart.

survival_counts <- data %>%
  group_by(sibsp, alive) %>%  
  summarise(count = n(), .groups = "drop")  

ggplot(survival_counts, aes(x = factor(sibsp), y = count, fill = alive)) +
  geom_bar(stat = "identity", position = "dodge") +  
  labs(title = "Survival by Number of Siblings/Spouses Aboard",
       x = "Number of Siblings/Spouses Aboard",
       y = "Count",
       fill = "Survival Status") +
  theme_minimal()

# Question 21.Create a histogram of the fare paid by passengers, highlighting those who
# survived versus those who did not.

data$alive <- factor(data$alive, levels = c("no", "yes"), labels = c("Not Survived", "Survived"))

ggplot(data, aes(x = fare, fill = alive)) +
  geom_histogram(binwidth = 30, color = "black", position = "dodge", alpha = 0.6, width = 8) +
  labs(title = "Histogram of Fares Paid by Passengers",
       x = "Fare",
       y = "Count",
       fill = "Survival Status") +
  theme_minimal() +
  scale_fill_manual(values = c("Not Survived" = "orange", "Survived" = "blue"))

# Question 22.Plot a stacked histogram of passenger ages, differentiated by survival
# status. Is this a good way to present the information for comparison?
# Ans: No. This is not a good way to compare because since it is stacked, 
#      some viewers may consider that people who didn't survived from the x axis and
#      Some viewers may consider only from above those who survived.
#      This may lead to incorrect data interpretation.

data$survived <- factor(data$survived, levels = c("0", "1"), labels = c("Not Survived", "Survived"))

ggplot(data, aes(x = age, fill = survived)) +
  geom_histogram(binwidth = 5, position = "stack", color = "black", alpha = 0.7) +
  labs(title = "Stacked Histogram of Passenger Ages by Survival Status",
       x = "Age",
       y = "Count",
       fill = "Survival Status") +
  theme_minimal() +
  scale_fill_manual(values = c("Not Survived" = "lightcoral", "Survived" = "lightgreen"))

# Question 23.Generate a bar plot showing the count of passengers in each class,
# segmented by embarkation town.

passenger_counts <- data %>%
  group_by(class, embark_town) %>%
  summarise(count = n(), .groups = "drop")

ggplot(passenger_counts, aes(x = class, y = count, fill = embark_town)) +
  geom_bar(stat = "identity", position = "dodge") +  
  labs(title = "Count of Passengers in Each Class by Embarkation Town",
       x = "Passenger Class",
       y = "Count",
       fill = "Embarkation Town") +
  theme_minimal() +
  scale_fill_brewer(palette = "Set1")  

# Question 24.Create a scatter plot of the fare paid and the age of passengers,
# differentiating the plot color by gender.


ggplot(data, aes(x = age, y = fare, color = sex)) +
  geom_point(alpha = 0.7) +  
  labs(title = "Scatter Plot of Fare vs. Age of Passengers",
       x = "Age",
       y = "Fare",
       color = "Gender") +
  theme_minimal() +
  scale_color_manual(values = c("male" = "red", "female" = "black"))

# Question 25.Plot a line chart showing the average age of passengers over the fare
# ranges.


data <- data %>%
  mutate(fare_range = cut(fare, 
                          breaks = seq(0, max(fare, na.rm = TRUE), by = 10), 
                          include.lowest = TRUE))

average_age_fare <- data %>%
  group_by(fare_range) %>%
  summarise(average_age = mean(age, na.rm = TRUE), .groups = "drop")
# Plotting the line chart
ggplot(average_age_fare, aes(x = fare_range, y = average_age)) +
  geom_line(group = 1, color = "blue", size = 1) + 
  geom_point(color = "darkgreen", size = 2) +  
  labs(title = "Average Age of Passengers Over Fare Ranges",
       x = "Fare Range",
       y = "Average Age") +
  theme_minimal()



# BOUNS Questions
# Qyestion 1. scatter plot showing the range of fare paid
#             by people from different town
ggplot(data, aes(x = fare, y = embark_town, color = embark_town)) +
  geom_point(alpha = 0.6) +  # Add points with some transparency
  labs(title = "Scatter Plot of Fare vs. Age",
       x = "Fare",
       y = "Town",
       color = "Embarkation Town") +
  theme_minimal() +
  scale_color_brewer(palette = "Set1")

# Question 2.Bar graph for Total number of male and female
ggplot(data, aes(x = sex)) +
  geom_bar(fill = "darkgreen", color = "black") +
  labs(title = "Number of Passengers in Each Class",
       x = "Gender",
       y = "Number of Passengers") +
  theme_minimal()
  
# Qyestion 3. Line graph showing Average fares paid by Male and Female
average_fare <- data %>%
  group_by(sex, age) %>%
  summarise(average_fare = mean(fare, na.rm = TRUE), .groups = "drop")
# Plotting the line chart
ggplot(average_fare, aes(x = age, y = average_fare, color = sex, group = sex)) +
  geom_line(size = 1) +
  labs(title = "Average Fare Paid by Class Over Age",
       x = "Age",
       y = "Average Fare") +
  theme_minimal()




