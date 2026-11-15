# BMI 5352 | Lesson 12 — Logistic Regression
# Original coursework: admissions (binary.csv), Titanic (titanic.txt)
# Run from the Statistical-Analysis-with-R project root:
# source("Lesson-12-Logistic-Regression/lesson12.R")
# Requires base R only. Creates outputs/ locally (excluded from Git by root .gitignore).

lesson_dir <- "Lesson-12-Logistic-Regression"
out_dir <- file.path(lesson_dir, "outputs")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

find_input <- function(file_name) {
  candidates <- c(file.path("private_data", file_name),
                  file.path(lesson_dir, "data", file_name), file_name)
  match <- candidates[file.exists(candidates)]
  if (!length(match)) stop(sprintf("Missing %s. Place it in project-root private_data/.", file_name))
  match[1]
}

save_table <- function(x, filename) {
  write.csv(x, file.path(out_dir, filename), row.names = FALSE, na = "")
}

model_table <- function(model) {
  s <- summary(model)$coefficients
  ci <- suppressMessages(suppressWarnings(confint.default(model)))
  data.frame(term = rownames(s), estimate_log_odds = unname(s[,1]),
             standard_error = unname(s[,2]), z_statistic = unname(s[,3]),
             p_value = unname(s[,4]), odds_ratio = unname(exp(s[,1])),
             odds_ratio_ci_lower = unname(exp(ci[,1])),
             odds_ratio_ci_upper = unname(exp(ci[,2])),row.names=NULL)
}

cat("Lesson 12: Logistic Regression\n")

# ---- Q1: graduate school admissions ----
# 400 observations; admit 0/1, gre, gpa, rank. Rank is not part of assigned models.
admissions <- read.csv(find_input("binary.csv"), stringsAsFactors=FALSE)
required_admissions <- c("admit", "gre", "gpa", "rank")
stopifnot(all(required_admissions %in% names(admissions)))
stopifnot(all(admissions$admit %in% c(0,1)))
stopifnot(all(complete.cases(admissions[, c("admit","gre","gpa")])))

save_table(data.frame(admit = c(0L,1L),
                      n = as.integer(table(factor(admissions$admit,levels=0:1))),
                      mean_gpa = as.numeric(tapply(admissions$gpa, factor(admissions$admit,levels=0:1),mean)),
                      median_gpa = as.numeric(tapply(admissions$gpa, factor(admissions$admit,levels=0:1),median))),
           "q1_admission_gpa_descriptive_summary.csv")

png(file.path(out_dir, "q1_gpa_by_admission_boxplots.png"),width=950,height=650,res=120)
boxplot(gpa ~ factor(admit,levels=0:1,labels=c("Not admitted","Admitted")),
        data=admissions, xlab="Admission outcome",ylab="GPA",
        main="GPA distribution by graduate admission outcome",col=c("#a8c8df","#84b8a1"))
grid(nx=NA,ny=NULL,col="grey90")
dev.off()

q1_gpa <- glm(admit ~ gpa, data=admissions, family=binomial(link="logit"))
q1_gpa_gre <- glm(admit ~ gpa + gre, data=admissions, family=binomial(link="logit"))
save_table(model_table(q1_gpa),"q1_gpa_only_logistic_coefficients.csv")
save_table(model_table(q1_gpa_gre),"q1_gpa_gre_logistic_coefficients.csv")
save_table(data.frame(model=c("GPA only","GPA + GRE"),
                      n=c(nobs(q1_gpa),nobs(q1_gpa_gre)),
                      AIC=c(AIC(q1_gpa),AIC(q1_gpa_gre)),
                      null_deviance=c(q1_gpa$null.deviance,q1_gpa_gre$null.deviance),
                      residual_deviance=c(deviance(q1_gpa),deviance(q1_gpa_gre))),
           "q1_admissions_model_fit.csv")

# Show fitted admission probability vs GPA, holding GRE at sample median in second model.
gpa_grid <- seq(min(admissions$gpa),max(admissions$gpa),length.out=160)
p1 <- predict(q1_gpa,newdata=data.frame(gpa=gpa_grid),type="response")
p2 <- predict(q1_gpa_gre,newdata=data.frame(gpa=gpa_grid,gre=median(admissions$gre)),type="response")
png(file.path(out_dir,"q1_fitted_admission_probabilities.png"),width=950,height=650,res=120)
plot(gpa_grid,p1,type="l",lwd=3,col="#22577a",ylim=c(0,1),
     xlab="GPA",ylab="Predicted admission probability",
     main="Logistic regression: admission probabilities")
lines(gpa_grid,p2,col="#b25e38",lwd=3,lty=2)
legend("topleft",legend=c("GPA only","GPA + GRE (GRE at median)"),
       col=c("#22577a","#b25e38"),lty=c(1,2),lwd=3,bty="n")
grid(col="grey90")
dev.off()

cat(sprintf("Q1 GPA-only model: GPA beta %.4f | OR %.4f | p %.6g\n",
            coef(q1_gpa)["gpa"],exp(coef(q1_gpa)["gpa"]),
            summary(q1_gpa)$coefficients["gpa","Pr(>|z|)"]))
cat(sprintf("Q1 GPA+GRE: adjusted GPA OR %.4f | adjusted GRE OR %.4f\n",
            exp(coef(q1_gpa_gre)["gpa"]),exp(coef(q1_gpa_gre)["gre"])))

# ---- Q2: Titanic survival by ticket class, sex and age ----
# The provided titanic.txt is tab-separated and already has 714 complete-age rows.
raw_titanic <- read.delim(find_input("titanic.txt"), stringsAsFactors=FALSE,
                          check.names=FALSE)
required_titanic <- c("Survived","Pclass","Sex","Age")
stopifnot(all(required_titanic %in% names(raw_titanic)))
titanic <- raw_titanic[, required_titanic]
titanic <- titanic[complete.cases(titanic), , drop=FALSE]
stopifnot(all(titanic$Survived %in% c(0,1)))
titanic$Pclass <- factor(titanic$Pclass,levels=c(1,2,3))
titanic$Sex <- factor(titanic$Sex,levels=c("female","male"))
stopifnot(!anyNA(titanic$Pclass),!anyNA(titanic$Sex))

survival_by_sex <- as.data.frame(table(Survived=titanic$Survived,Sex=titanic$Sex),
                                 stringsAsFactors=FALSE)
n_by_sex <- as.numeric(table(titanic$Sex))
survival_by_sex$within_sex_proportion <- survival_by_sex$Freq /
  n_by_sex[match(survival_by_sex$Sex,levels(titanic$Sex))]
save_table(survival_by_sex,"q2_survival_by_sex_contingency.csv")

class_summary <- aggregate(Survived ~ Pclass,data=titanic,
                           FUN=function(v)c(survived=sum(v),total=length(v),rate=mean(v)))
class_summary <- data.frame(Pclass=as.character(class_summary$Pclass),
                            survived=class_summary$Survived[,"survived"],
                            total=class_summary$Survived[,"total"],
                            survival_proportion=class_summary$Survived[,"rate"])
save_table(class_summary,"q2_survival_by_ticket_class.csv")

png(file.path(out_dir,"q2_survival_rate_by_ticket_class.png"),width=950,height=650,res=120)
bp <- barplot(class_summary$survival_proportion,names.arg=paste("Class",class_summary$Pclass),
              col=c("#285e83","#67a1bb","#a4c9d9"),ylim=c(0,0.8),
              ylab="Proportion who survived",xlab="Ticket class (Pclass)",
              main="Titanic survival rate by ticket class")
text(bp,class_summary$survival_proportion+0.035,
     labels=sprintf("%.1f%%",100*class_summary$survival_proportion))
dev.off()

survival_model <- glm(Survived ~ Pclass + Sex + Age,data=titanic,
                      family=binomial(link="logit"))
save_table(model_table(survival_model),"q2_titanic_logistic_coefficients.csv")
save_table(data.frame(n=nobs(survival_model), AIC=AIC(survival_model),
                      null_deviance=survival_model$null.deviance,
                      residual_deviance=deviance(survival_model)),
           "q2_titanic_model_fit.csv")

# Predicted probabilities by age, sex and class, all from fitted model.
new_profiles <- expand.grid(Age=seq(5,75,by=1),
                            Sex=factor(c("female","male"),levels=levels(titanic$Sex)),
                            Pclass=factor(c(1,2,3),levels=levels(titanic$Pclass)))
new_profiles$predicted_survival_probability <- predict(survival_model,
                                                       newdata=new_profiles,type="response")
save_table(new_profiles,"q2_titanic_predicted_survival_profiles.csv")

png(file.path(out_dir,"q2_titanic_survival_by_age_sex_class.png"),width=1050,height=700,res=120)
plot(NULL,xlim=c(5,75),ylim=c(0,1),xlab="Passenger age (years)",
     ylab="Predicted survival probability",
     main="Adjusted Titanic survival probability by age, sex and class")
cols <- c("#21618c","#1f8f67","#af6a2b")
for (j in 1:3) for (sx in c("female","male")) {
  d <- subset(new_profiles, Pclass==as.character(j) & Sex==sx)
  lines(d$Age,d$predicted_survival_probability,col=cols[j],lwd=2,
        lty=if(sx=="female") 1 else 2)
}
legend("topright",legend=c("Class 1","Class 2","Class 3","Female","Male"),
       col=c(cols,"black","black"),lty=c(1,1,1,1,2),lwd=2,bty="n",cex=0.85)
grid(col="grey90")
dev.off()

cat(sprintf("Q2 Titanic: %d complete cases; male OR %.4f; age OR per year %.4f\n",
            nrow(titanic),exp(coef(survival_model)["Sexmale"]),
            exp(coef(survival_model)["Age"])))
cat("Q2 survival by class: ",paste(sprintf("%s: %.1f%%",class_summary$Pclass,
                                     100*class_summary$survival_proportion),collapse=" | "),"\n",sep="")
cat("Lesson 12 completed successfully. Outputs:",out_dir,"\n")
