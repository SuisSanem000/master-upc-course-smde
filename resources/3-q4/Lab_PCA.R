###############################################################
######                                                   ######
###### R SCRIPT: Principal Component and Factor Analysis ######                      
######                                                   ######
######           Nihan Acar-Denizli, PhD                 ######
######                                                   ######
###############################################################

#####################################
### Example: USArrests data   #######
### USArrests data PCA and FA #######
#####################################

#install.packages("HSAUR")
library(HSAUR)
data<-USArrests

### PCA with princomp function (based on spectral value decomposition) ##
?princomp
pcUSA<-princomp(data,cor=TRUE) 
summary(pcUSA)

eigs<-pcUSA$sdev^2
eigs
plot(eigs,type="b")

pcUSA$loadings
biplot(pcUSA)

#### PCA with prcomp function (based on singular value decompositon)###
prusa<-prcomp(data,scale. = TRUE)
summary(prusa)

prusa$sdev^2
prusa$rotation

biplot(prusa)

##########################################
### PCA to Factor computations
#aij=sqrt(eig_j)*u_ji
a_11<-pcUSA$loadings[1,1]*sqrt(eigs[1])
a_12<-pcUSA$loadings[1,2]*sqrt(eigs[2])
eigs[1]

# Factor correlations
pcUSA$loadings[1,]*sqrt(eigs)
pcUSA$loadings[2,]*sqrt(eigs)
pcUSA$loadings[3,]*sqrt(eigs)
pcUSA$loadings[4,]*sqrt(eigs)

### Communalities
com1<-(pcUSA$loadings[1,]*sqrt(eigs))^2
sum(com1[1:2])
#########################################

#### FACTOR ANALYSIS OF USA arrest data ###
install.packages("FactoMineR")
library(FactoMineR)
?PCA
usafa <- PCA(data)
summary(usafa)
names(usafa)

usafa$eig

##Individual scores
usafa$ind$coord

#factor loadings
usafa$var
names(usafa$var)
usafa$var$cor
usafa$var$coord

#Square of factor loadings communalities of variables
usafa$var$cos2
apply(usafa$var$cos2[,1:2],1,sum)

# Contributions of variables at each dimension 
usafa$var$contrib
apply(usafa$var$contrib[,1:2],2,sum)

#####################################
## Factor correlations to PC loadings
x1coef<-usafa$var$cor[1,]/sqrt(eigs)
x2coef<-usafa$var$cor[2,]/sqrt(eigs)
x3coef<-usafa$var$cor[3,]/sqrt(eigs)
x4coef<-usafa$var$cor[4,]/sqrt(eigs)
rbind(x1coef,x2coef,x3coef,x4coef)
#####################################

#####################################
###### PCA On Heptathlon Data #######
#####################################
##### PCA with FactoMineR ###########
#####################################

###### Bartlett's Test of Spherecity#####
install.packages("psych")
library(psych)

## Bartlett test requires the computation of the correlation matrix R and the number of observations.
install.packages("HSAUR")
library(HSAUR)

data("heptathlon", package = "HSAUR")
R<-cor(heptathlon)
print(R)

## Bartlett tests if the correlation matrix is an identity matrix. 
#### (H0:R=I) ##
### If we reject the null hypothesis the variables are correlated.
?cortest.bartlett
n<-nrow(heptathlon)
cortest.bartlett(R,n)

###### Kaiser-Meyer-Olkin (KMO) Test ###
## We can use kmo function written by Prof. Shigenobu Aok.
### (http://minato.sip21c.org/swtips/factor-in-R.pdf)
kmo <- function(x)
{
  x <- subset(x, complete.cases(x))       # Omit missing values
  r <- cor(x)                             # Correlation matrix
  r2 <- r^2                               # Squared correlation coefficients
  i <- solve(r)                           # Inverse matrix of correlation matrix
  d <- diag(i)                            # Diagonal elements of inverse matrix
  p2 <- (-i/sqrt(outer(d, d)))^2          # Squared partial correlation coefficients
  diag(r2) <- diag(p2) <- 0               # Delete diagonal elements
  KMO <- sum(r2)/(sum(r2)+sum(p2))
  MSA <- colSums(r2)/(colSums(r2)+colSums(p2))
  return(list(KMO=KMO, MSA=MSA))
}

#KMO index
kmo(heptathlon)
kmo(heptathlon[,-8])

### PCA of heptathlon data ######
library(FactoMineR)
?PCA
pca_hep<-PCA(heptathlon,quanti.sup = 8)

### Explained Variation ###
pca_hep$eig
plot(pca_hep$eig[,1], type="o", main="Scree Plot")

## Component Loadings ## 
pca_hep$var$coord
pca_hep$var$coord[,1:2]

# Scores of PC1 and PC2
pca_hep$ind$coord[,1:2]
plot(pca_hep)
summary(pca_hep)

#Changing direction of some variables
heptathlon$hurdles <- max(heptathlon$hurdles) - heptathlon$hurdles
heptathlon$run200m <- max(heptathlon$run200m) - heptathlon$run200m
heptathlon$run800m <- max(heptathlon$run800m) - heptathlon$run800m

pca_hep<-PCA(heptathlon,quanti.sup = 8)
summary(pca_hep)
?PCA

#### PCR ####

### Principal Component Regression with two components ###
heptathlon$PC1<-pca_hep$ind$coord[,1]
heptathlon$PC2<-pca_hep$ind$coord[,2]
cor(heptathlon)

reg_pc<-lm(score ~ PC1 + PC2, data=heptathlon)
summary(reg_pc)

##### Assumptions ###
#1. Normality
#Shapiro Wilks Test
shapiro.test(residuals(reg_pc))
# The error term does not follow a Normal distribution. (p<0.05)
hist(residuals(reg_pc))

### 2. Homogenity of Variance ###
# Residual Analysis #
plot(residuals(reg_pc))
##
rownames(heptathlon)

##Breusch Pagan Test
install.packages("lmtest")
library(lmtest)
bptest(reg_pc)
# H0 is accepted (p>0.05).
# The homogenity of variances is provided.

### 3. The independence of errors ### 
dwtest(reg_pc, alternative = "two.sided")
# There is not an autocorrelaiton in the data set (p>0.05).
# The errors/observations are independent.

#########################################
#### PCA without the last observation ###
data("heptathlon", package = "HSAUR")
#Changing direction of some variables
heptathlon$hurdles <- max(heptathlon$hurdles) - heptathlon$hurdles
heptathlon$run200m <- max(heptathlon$run200m) - heptathlon$run200m
heptathlon$run800m <- max(heptathlon$run800m) - heptathlon$run800m

pca2<-PCA(heptathlon, quanti.sup = 8, ind.sup = 25)
summary(pca2)

reg_pca2<-lm(score~pca2$ind$coord[,1], data=heptathlon[-25,])
summary(reg_pca2)

#1. Normality
#Shapiro Wilks Test
shapiro.test(residuals(reg_pca2))
# The error term follows a Normal distribution. (p<0.05)
hist(residuals(reg_pca2))
### 2. Homogenity of Variance ###
# Residual Analysis #
plot(residuals(reg_pca2))

##Breusch Pagan Test
bptest(reg_pca2)
# H0 is accepted (p>0.05).
# The homogenity of variances is provided.

### 3. The independence of errors ### 
dwtest(reg_pca2, alternative = "two.sided")


### PCA without outlieying observation of 12 can be tried ###
pca_hep2<-PCA(heptathlon[,1:8],quanti.sup = c(8), ind.sup = 12)

reg_pc2<-lm(score~pca_hep2$ind$coord[,1], data=heptathlon[-12,])
summary(reg_pc2)

#1. Normality
#Shapiro Wilks Test
shapiro.test(residuals(reg_pc2))
# The error term follows a Normal distribution. (p<0.05)
hist(residuals(reg_pc2))
### 2. Homogenity of Variance ###
# Residual Analysis #
plot(residuals(reg_pc2))

##Breusch Pagan Test
bptest(reg_pc2)
# H0 is accepted (p>0.05).
# The homogenity of variances is provided.

### 3. The independence of errors ### 
dwtest(reg_pc, alternative = "two.sided")

#### Varimax Rotation ###
?varimax
varimax(pca_hep2$var$coord[,1:2])

