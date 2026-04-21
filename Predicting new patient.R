library(rms)
library(glmnet)

#Load SVT model, RDS file provided in GitHub folder
SVTmodel <- readRDS(file = "SVTmodel.rds")

#example patient (male, 80 years, no cancer, varicose veins present, no history of DVTPE)
example_patient <- data.frame(age = 80, 
                              sex = factor(1, levels = c(0,1)), 
                              cancerNEW = factor(0, levels = c(0,1)), 
                              ab_varicose = factor(0, levels = c(0,1)),
                              DVTPEhist = factor(0, levels = c(0,1))) 

#Model formula
formula <-  ~ rcs(as.numeric(age), c(28, 53, 69, 85))*sex + cancerNEW + ab_varicose + DVTPEhist

#Construct the matrix
new_x <- model.matrix(formula, data = example_patient)

# Predicted risk example patient
pred <- as.numeric(predict(SVTmodel, type = "response", s = "lambda.min", newx=new_x))
pred # predicted risk is 2.7% 

