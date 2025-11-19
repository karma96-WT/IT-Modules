#student Number: 02230158
#class         : 2IT  







##firstly, to load the data we need a packet -- readxl package (read excel file or folder)

install.packages("readxl")
library(readxl)

# Reading the Excel file
data <- read.csv("./titani_dataset.csv")
#checking if the data is loaded or not (viewing)
View(data)






#####       Question1       #####
#descriptive statistics summary on numeric and categorical variables

# Instilling package
install.packages("psych")
library(psych) #load the package

# Descriptive statistics for numeric variables
describe(data[, sapply(data, is.numeric)])

#Categorical variables

table(data$survived)
table(data$pclass)
table(data$sex)
table(data$age)
table(data$sibsp)
table(data$parch)
table(data$embarked)
table(data$class)
table(data$who)
table(data$adult_male)
table(data$deck)
table(data$embark_town)
table(data$alive)
table(data$alone)


#####       Question2       #####
#Plotting a histogram of the number of passengers in each class using library(ggplot2)

install.packages("ggplot2")  #installing package
library(ggplot2) #loading library

ggplot(data, aes(x = class)) + 
  geom_bar(fill = "lightgreen") +  #using color --lightgreen
  labs(title = "Number of Passengers in Each Class", #title
       x = "Passenger Class", #on x-axis
       y = "Number of Passengers") + #on y-axis
  theme_minimal()

#####       Question3       #####
#Histogram of passengers' ages, highlighting the number of passengers over 60 years old.

library(ggplot2) #load ggplot library 


#variable for age > 60
ageOver_60 <- data[data$age > 60, ]

# Plotting the histogram of passengers' ages

ggplot(data, aes(x = age)) +
  geom_histogram(binwidth = 5, fill = "blue", alpha = 0.7) +  # Histogram for all ages: interval 10, color blue, transparency 0.7
  geom_histogram(data = ageOver_60, aes(x = age), fill = "red", alpha = 0.7) +  # Highlighting ages over 60 color red, transparency 0.7
  labs(title = "Passengers' Ages", #title
       x = "Age", #age on x-axis
       y = "Number of Passengers") + #Number of Passengers on y-axis
  theme_minimal() #running
#There are 177 rows containing undefined value (no value mentioned ,age)



#####       Question4       #####
#Distribution of the fare paid using a density plot

# Creating a density plot for the fare paid

ggplot(data, aes(x = fare)) +
  geom_density(fill = "lightblue", alpha = 0.7) +  
  labs(title = "Density Plot of Fare Paid",
       x = "Fare",
       y = "Density") +
  theme_minimal()

#####       Question5       #####
#a bar plot for count of passengers who survived vs those who did not.

library(ggplot2) #load ggplot library 


ggplot(data, aes(x = alive)) +
  geom_bar(fill= "pink", alpha = 1) +
  labs(x =  "alive or not", y = "count", title =  "Bar plot for Survived or Not")
  
  
  


#####       Question6       #####
#Generating a pie chart representing the proportion of passengers from each embarkation town.

library(ggplot2) #load ggplot library 
#additional library is needed library(dplyr)
#install.packages("dplyr")
library(dplyr)



count_data <- data %>%
  group_by(embark_town) %>%
  summarize(count = n())

# Creating the pie chart
ggplot(count_data, aes(x = "", y = count, fill = embark_town)) +
  geom_bar(stat = "identity", width = 1) +  # Bars for the pie chart
  coord_polar("y") +  # Converting to polar coordinates for pie chart ..making circular
  labs(title = "Passengers from Each Embarkation Town") +
  theme_minimal()  # Clean theme without axes





#####       Question7       #####
#Relationship between age and fare using a scatter plot, age: x-axis, fare: y-axis

library(ggplot2) #load ggplot library 

ggplot(data, aes(x= age, y=fare)) +
  geom_point(color = "purple", alpha = 0.7) +
  labs(x= "age",
       y= "fear",
       title = "Age vs Fare")+
  theme_minimal()






#####       Question8        #####
#a line chart representing the average fare paid by class over the range of ages.

library(ggplot2) #load ggplot library 

ggplot(data, aes(x = age, y = fare, color = as.factor(pclass))) +
  stat_summary(fun = mean, geom = "line") +  # Mean fare by class
  labs(title = "Average Fare by Class over Age", 
       x = "Age", 
       y = "Average Fare", 
       color = "Passenger Class") +
  theme_minimal()

#####       Question9        #####
# bar plot comparing the survival rates of males and females.

library(ggplot2) #load ggplot library 

ggplot(data, aes(x = sex, fill = as.factor(survived))) +
  # dodge: specifies how bars for different categories within each group should be positioned.
  #Else it stack on top of other
  geom_bar(position = "dodge") + 
  labs(title = "             Survival Rates by Gender", 
       x = "Gender", 
       y = "Count", 
       fill = "survived") +
  #giving manual color and labels using the method "scale_fill_manual()"
  scale_fill_manual(values = c("0" = "red", "1" = "green"),
                    labels = c("0" = "Did Not Survive", "1" = "Survived")) +
  theme_minimal()
#####       Question10       #####
#Stacked bar plot of passenger counts by class, segmented by survival status.


library(ggplot2) #load ggplot library 

ggplot(data, aes(x = pclass, fill = as.factor(survived))) +
  geom_bar() +
  labs(title = "Passenger Counts by Class and Survival Status", 
       x = "Passenger Class (pclass)", 
       y = "Count", 
       fill = "Survived") +
  scale_fill_manual(
    values = c("0" = "orange", "1" = "purple"),
    labels = c("0" = "Did not Survived", "1" = "Survived" ))  +
  theme_minimal()








#####       Question11       #####
#Side-by-side box plot comparing fares paid by passengers who survived and those who did not.

library(ggplot2) #load ggplot library 

ggplot(data, aes(x= as.factor(survived), y = fare, fill = as.factor(survived))) +
  geom_boxplot()+
  labs(x = "survived",
       y = "fare",
       title = "fares paid vs survival",
       fill = "Survival status")+
  scale_fill_manual(
    values = c("0" = "pink", "1" = "yellow"),
    labels = c("0" = "Did not Survived", "1" = "Survived" ))  +
  
  theme_minimal()









#####       Question12       #####
# correlation between the number of siblings/spouses aboard and the survival status using a scatter plot.

library(ggplot2) #load ggplot library 


ggplot(data, aes(x = sibsp, y = survived, color = as.factor(survived))) +
  geom_jitter( width = 0.5) + #geom_point() is not working
  labs(title = "Scatter Plot of Siblings/Spouses Aboard vs Survival Status", 
       x = "Number of Siblings/Spouses Aboard (sibsp)", 
       y = "Survival Status",
       color = "Survived") +
  scale_color_manual(values = c("0" = "orange", "1" = "yellow"),
                     labels = c("0" = "did Not Survive", "1" = "Survived")) +
  theme_minimal()

#####       Question13       #####
# correlation between the number of siblings/spouses aboard and the survival status using a scatter plot.

library(ggplot2) #load ggplot library 

ggplot(data, aes(x = age, fill = as.factor(parch))) +
  geom_histogram(binwidth = 5) +
  labs(title = "Age Distribution by Presence of Parents/Children Aboard", 
       x = "Age", 
       y = "Count", 
       fill = "no. of Parents/Children Aboard") +
  theme_minimal()



#####       Question14       #####
#  bar plot displaying the average age of passengers in each class.

library(ggplot2) #load ggplot library 

ggplot(data, aes(x = pclass, y = age)) +
  stat_summary(fun = mean, geom = "bar", fill = "maroon") +
  labs(title = "Average Age of Passengers by Class", 
       x = "Passenger Class", 
       y = "Average Age") +
  theme_minimal()








#####       Question15       #####
#  distribution of passenger ages using a violin plot.

library(ggplot2) #load ggplot library

ggplot(data, aes(x = pclass, y = age, fill = as.factor(pclass))) +
  geom_violin() +
  labs(title = "Distribution of Passenger Ages by Class", 
       x = "Passenger Class", 
       y = "Age",
       fill = "pclass") +
  scale_fill_manual(
    values = c("1" = "darkred", "2" = "darkgreen" ,"3" = "darkblue"),
    labels  = c("1" = "1: first class", "2" = "2: second class" ,"3" = "3 : third class")) +
  theme_minimal()

#####       Question16      #####
# scatter plot with the fare paid on the y-axis and age on the
# x-axis, color-coded by the embarkation town.

library(ggplot2) #load ggplot library

ggplot(na.omit(data), aes(x = age, y = fare, color = as.factor(embark_town))) +
  geom_point(size = 1.4) +
  labs(title = "Fare vs Age Based on Embarkation Town",
       x = "Age",
       y = "Fare",
       color = "Embarkation Town") +
  scale_color_manual(
    values = c("Cherbourg" = "maroon", "Queenstown" = "black", "Southampton" = "yellow")
  ) +
  theme_minimal()

#####       Question17      #####
# cumulative distribution function (CDF) of fares paid by passengers.

library(ggplot2) #load ggplot library

ggplot(data, aes(x = fare)) +
  stat_ecdf(geom = "step") +
  labs(title = "Cumulative Distribution Function of Fares Paid", 
       x = "Fare", 
       y = "Cumulative Probability") +
  theme_minimal()

#####       Question18      #####
#  box plot comparing ages of passengers across different embarkation towns..

library(ggplot2)

ggplot(na.omit(data), aes(x = embark_town, y = age, fill = embark_town)) +
  geom_boxplot() +
  labs(title = "Box Plot of Ages by Embarkation Town", 
       x = "Embarkation Town", 
       y = "Age") +
  scale_fill_manual(values = c("Cherbourg" = "blue", "Queenstown" = "green", "Southampton" = "purple")) +
  theme_minimal()



#####       Question19      #####
#  line chart of the total number of passengers who survived over time .

library(ggplot2) #load ggplot library

#doesn't have a direct "time" variable,
#we can simulate this by plotting the cumulative sum of survivors
#across rows

data$index <- 1:nrow(data)

ggplot(data, aes(x = index, y = cumsum(survived))) +
  geom_line(color = "blue") +
  labs(title = "Cumulative Number of Survivors Over Time (Row Index)", 
       x = "Index", 
       y = "Survivors") +
  theme_minimal()









#####       Question20      #####
#  relationship between survival and the number of
#siblings/spouses aboard using a grouped bar chart .

library(ggplot2) #load ggplot library

ggplot(data, aes(x = sibsp, fill = as.factor(survived))) +
  geom_bar(position = "dodge") +
  labs(title = "Survival vs Number of Siblings/Spouses Aboard", 
       x = "Number of Siblings/Spouses Aboard", 
       y = "Count", 
       fill = "Survived") +
  scale_fill_manual(values = c("0" = "red", "1" = "green"),
                    labels = c("0" = "did Not Survive", "1" = "Survived")) +
  theme_minimal()

#####       Question21      #####
#   histogram of the fare paid by passengers, highlighting those who
#  survived versus those who did not.


library(ggplot2) #load ggplot library

ggplot(data, aes(x = fare, fill = as.factor(survived))) +
  geom_histogram(binwidth = 10, alpha = 0.7, position = "identity") +
  labs(title = "Fare Paid by Passengers (Survived vs Not Survived)", 
       x = "Fare paid", 
       y = "Count", 
       fill = "Survival status") +
  scale_fill_manual(values = c("0" = "green", "1" = "purple"),
                    labels = c("0" = " did not Survived", "1" = "Survived")) +
  theme_minimal()

#####       Question22      #####
#    stacked histogram of passenger ages, differentiated by survival
#    status


library(ggplot2) #load ggplot library

ggplot(data, aes(x = age, fill = as.factor(survived))) +
  geom_histogram(binwidth = 2, alpha = 0.7, position = "stack") +
  labs(title = "Passenger Ages (by Survival Status)", 
       x = "Age", 
       y = "Count", 
       fill = "Survival status") +
  scale_fill_manual(values = c("0" = "maroon", "1" = "yellow"),
                    labels = c("0" = "didn't Survived", "1" = "Survived")) +
  theme_minimal()

#####       Question23      #####
#     bar plot showing the count of passengers in each class,
#     segmented by embarkation town


library(ggplot2) #load ggplot library


ggplot(data, aes(x = pclass, fill = as.factor(embarked))) +
  geom_bar(position = "dodge") +
  labs(title = "Passenger Count by Class (by Embarkation Town)", 
       x = "Passenger Class", 
       y = "Count", 
       fill = "Embark Town") +
  scale_fill_manual(values = c("C" = "maroon", "Q" = "yellow", "S" = "darkblue"),
                    labels = c("C" = "Cherbourg", "Q" = "Queenstown", "S" = "Southampton")) +
  theme_minimal()

#####       Question24      #####
#     scatter plot of the fare paid and the age of passengers,
#     differentiating the plot color by gender


library(ggplot2) #load ggplot library

ggplot(na.omit(data), aes(x = age, y = fare, color = as.factor(sex))) +
  geom_point(size = 1.5, alpha = 0.7) +
  labs(title = "Fare vs Age ( by Gender)", 
       x = "Age", 
       y = "Fare", 
       color = "Gender") +
  scale_color_manual(values = c("male" = "maroon", "female" = "black")) +
  theme_minimal()



#####       Question25      #####
#     line chart showing the average age of passengers over the fare
     #ranges


library(ggplot2) #load ggplot library

ggplot(na.omit(data), aes(x = fare, y = age, group = 1)) +
  geom_line(color = "blue", linewidth = 1) +
  labs(title = "Average Age of Passengers Over Fare Ranges", 
       x = "Fare Range", 
       y = "Average Age") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))










#######################Bonus###############
##### Q1  #####

#What percentage of female passengers survived compared to male passengers (using bar ghaph)?

library(ggplot2) #load ggplot library

genderSurvival <- aggregate(survived ~ sex,na.omit(data),FUN = function(x) mean(x) * 100)  #rate == %

# Bar plot for survival rate by gender
ggplot(genderSurvival, aes(x = sex, y = survived, fill = sex)) +
  geom_bar(stat = "identity", width = 0.5) +
  labs(title = "Survival Rate by Gender ",
       x = "Gender",
       y = "Survival Rate") +
  scale_fill_manual(values = c("male" = "brown", "female" = "pink")) +
  theme_minimal()

##### Q2  #####

#make a Pie Chart for the Number of Males, Females, and Children (base on who)


library(ggplot2) #load ggplot library


ggplot(data, aes(x = "", fill = who)) +
  geom_bar(width = 1) +
  coord_polar("y") +
  labs(title = "Males vs Females vs Children on the Ship",
       fill = "Group") +
  scale_fill_manual(values = c("man" = "maroon", "woman" = "brown", "child" = "purple")) +
  theme_minimal()



##### Q3 #####

#How many children (under 18) were aboard, and what was their survival rate?


children <- data[data$age < 18, ]
children_count <- nrow(children)
children_survival_rate <- mean(children$survived, na.rm = TRUE) * 100  # Convert to percentage

cat("Number of children on board:", children_count, "\n")
cat("Survival rate of children:", children_survival_rate, "%\n")





##### Q4 #####

# plot bar graph based on survival of passengers grouped by the town they are from.
library(ggplot2) #load ggplot library

ggplot(data, aes(x = embark_town, fill = as.factor(survived))) +
  geom_bar(position = "dodge") +
  labs(title = "Survival Count by Embarkation Town",
       x = "Embark Town",
       y = "Count (no. of People)",
       fill = "Survived") +
  scale_fill_manual(values = c("0" = "maroon", "1" = "purple"),
                    labels = c("0" = "didn't Survive", "1" = "Survived")) +
  theme_minimal()
