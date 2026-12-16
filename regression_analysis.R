# Verilerin okunmasi
veri <- read.table(file.choose(), header = TRUE)

# Veri setinin incelenmesi
head(veri)
dim(veri)
str(veri)
# x4 degiskeninin kategorik olarak tanimlanmasi
veri$x4 <- as.factor(veri$x4)

# Kontrol
str(veri)
table(veri$x4)

# 2. Tanimlayici istatistikler

summary(veri)

# Standart sapma
sapply(veri[,1:4], sd)

# Varyans
sapply(veri[,1:4], var)

# Frekans tablosu
table(veri$x4)

# Yuzde dagilimi
prop.table(table(veri$x4))*100

# 3. Dogrusallik ve normallik incelemesi

# 3.1. Dogrusallik incelemesi

par(mfrow = c(2,2))

plot(veri$x1, veri$y,
     xlab = "Uyku Suresi",
     ylab = "Sinav Notu",
     main = "Y - X1",
     pch = 19)

abline(lm(y ~ x1, data = veri), col = "red")

plot(veri$x2, veri$y,
     xlab = "Bireysel Ders Calisma Suresi",
     ylab = "Sinav Notu",
     main = "Y - X2",
     pch = 19)

abline(lm(y ~ x2, data = veri), col = "red")

plot(veri$x3, veri$y,
     xlab = "Ek Ders Alma Suresi",
     ylab = "Sinav Notu",
     main = "Y - X3",
     pch = 19)

abline(lm(y ~ x3, data = veri), col = "red")

boxplot(y ~ x4, data = veri,
        xlab = "Ders Calisma Yontemi",
        ylab = "Sinav Notu",
        main = "Y - X4")

par(mfrow = c(1,1))
# Korelasyon matrisi

round(cor(veri[,1:4]), 3)

# 3.2. Normallik incelemesi

# Histogram grafikleri

par(mfrow = c(2,2))

hist(veri$y,
     main = "Y Histogrami",
     xlab = "Sinav Notu",
     ylab = "Frekans",
     col = "lightblue")

hist(veri$x1,
     main = "X1 Histogrami",
     xlab = "Uyku Suresi",
     ylab = "Frekans",
     col = "lightblue")

hist(veri$x2,
     main = "X2 Histogrami",
     xlab = "Bireysel Ders Calisma Suresi",
     ylab = "Frekans",
     col = "lightblue")

hist(veri$x3,
     main = "X3 Histogrami",
     xlab = "Ek Ders Alma Suresi",
     ylab = "Frekans",
     col = "lightblue")

par(mfrow = c(1,1))

# Q-Q grafikleri

par(mfrow = c(2,2))

qqnorm(veri$y, main = "Y Q-Q Grafigi")
qqline(veri$y, col = "red", lwd = 2)

qqnorm(veri$x1, main = "X1 Q-Q Grafigi")
qqline(veri$x1, col = "red", lwd = 2)

qqnorm(veri$x2, main = "X2 Q-Q Grafigi")
qqline(veri$x2, col = "red", lwd = 2)

qqnorm(veri$x3, main = "X3 Q-Q Grafigi")
qqline(veri$x3, col = "red", lwd = 2)

par(mfrow = c(1,1))

png("Sekil3.png", width = 1400, height = 1000, res = 150)

par(mfrow = c(2,2), mar = c(4,4,3,1))

qqnorm(veri$y, main = "Y Q-Q Grafigi")
qqline(veri$y, col = "red", lwd = 2)

qqnorm(veri$x1, main = "X1 Q-Q Grafigi")
qqline(veri$x1, col = "red", lwd = 2)

qqnorm(veri$x2, main = "X2 Q-Q Grafigi")
qqline(veri$x2, col = "red", lwd = 2)

qqnorm(veri$x3, main = "X3 Q-Q Grafigi")
qqline(veri$x3, col = "red", lwd = 2)

dev.off()

getwd

# 3.2.3. Shapiro-Wilk normallik testi

shapiro.test(veri$y)

shapiro.test(veri$x1)

shapiro.test(veri$x2)

shapiro.test(veri$x3)

# 3.3. Degisken donusumleri

# Logaritmik donusum
log_y <- log(veri$y)

# Karekok donusumu
karekok_y <- sqrt(veri$y)

# Normallik testleri
shapiro.test(log_y)

shapiro.test(karekok_y)

# 4. Coklu regresyon modeli ve artik incelemesi

# 4.1. Ilk regresyon modelinin kurulmasi

model1 <- lm(y ~ x1 + x2 + x3 + x4, data = veri)

summary(model1)


# 4.2. Artik incelemesi

par(mfrow = c(2,2))

plot(model1)

par(mfrow = c(1,1))

# Artiklarin normallik testi

shapiro.test(residuals(model1))

# 4.3. Aykiri ve etkili gozlemlerin incelenmesi

# Standartlastirilmis artiklar
standart_artik <- rstandard(model1)

which(abs(standart_artik) > 3)

# Ogrencilendirilmis artiklar
student_artik <- rstudent(model1)

which(abs(student_artik) > 3)

# Cook uzakligi
cook <- cooks.distance(model1)

n <- nrow(veri)

which(cook > 4/n)

# Kaldirac degerleri
kaldirac <- hatvalues(model1)

p <- length(coef(model1))

which(kaldirac > 2*p/n)

# 4.4. Duyarlilik analizi

# Cook uzakligi sinirini asan gozlemler
etkili <- which(cook > 4/n)

# Karsilastirma icin yeni veri seti
veri2 <- veri[-etkili, ]

dim(veri2)

# Ikinci regresyon modeli
model2 <- lm(y ~ x1 + x2 + x3 + x4, data = veri2)

summary(model2)

# Artik incelemesi
par(mfrow = c(2,2))

plot(model2)

par(mfrow = c(1,1))

# Artiklarin normallik testi
shapiro.test(residuals(model2))

# 4.5. Ikinci modelin artik incelemesi

# Standartlastirilmis artiklar
standart2 <- rstandard(model2)

which(abs(standart2) > 3)

# Ogrencilendirilmis artiklar
student2 <- rstudent(model2)

which(abs(student2) > 3)

# Cook uzakligi
cook2 <- cooks.distance(model2)

n2 <- nrow(veri2)

which(cook2 > 4/n2)

# Kaldirac degerleri
kaldirac2 <- hatvalues(model2)

p2 <- length(coef(model2))

which(kaldirac2 > 2*p2/n2)

# Potansiyel aykiri gozlemlerin incelenmesi

veri2[abs(student2) > 2, ]

# 4.6. Ucuncu modelin incelenmesi

# Incelenecek gozlemler
indeks <- which(abs(student2) > 2)

# Karsilastirma veri seti
veri3 <- veri2[-indeks, ]

dim(veri3)

# Ucuncu regresyon modeli
model3 <- lm(y ~ x1 + x2 + x3 + x4, data = veri3)

summary(model3)

# Artik grafikleri
par(mfrow = c(2,2))

plot(model3)

par(mfrow = c(1,1))

# Artiklarin normallik testi
shapiro.test(residuals(model3))

# 4.7. Ucuncu modelin artik incelemesi

n3 <- nrow(veri3)
p3 <- length(coef(model3))

# Standartlastirilmis artiklar
standart3 <- rstandard(model3)

which(abs(standart3) > 3)

# Ogrencilendirilmis artiklar
student3 <- rstudent(model3)

which(abs(student3) > 3)

# Cook uzakligi
cook3 <- cooks.distance(model3)

which(cook3 > 4/n3)

# Kaldirac degerleri
kaldirac3 <- hatvalues(model3)

which(kaldirac3 > 2*p3/n3)

# En buyuk Cook uzakligi
max(cook3)

# 5. Kestirim denklemi ve model anlamlilik testi

# Regresyon katsayilari ve standart hatalar

summary(model3)

coef(summary(model3))

# Varyans analizi tablosu

anova(model3)

# Modelin genel F testi

model0 <- lm(y ~ 1, data = veri3)

anova(model0, model3)

# F kritik degeri

qf(0.95, 5, 87)

# 6. Regresyon katsayilarinin anlamlilik testi

# Katsayilarin bireysel anlamliliklari
coef(summary(model3))

# Kritik t degeri
qt(0.975, 87)

# Degiskenlerin kismi F testleri
drop1(model3, test = "F")

# 7. Belirtme katsayilari

# R-kare
summary(model3)$r.squared

# Duzeltilmis R-kare
summary(model3)$adj.r.squared

# 8. Regresyon katsayilarinin guven araliklari

# %99 guven duzeyi icin kritik t degeri

qt(0.995, 87)

# %99 guven araliklari

confint(model3, level = 0.99)

# Sonuclarin dort basamaga yuvarlanmasi

round(confint(model3, level = 0.99), 4)

# 9. Degisen varyanslilik incelemesi

# 9.1. Grafiksel inceleme

par(mfrow = c(1,2))

plot(fitted(model3), residuals(model3),
     xlab = "Tahmin Edilen Degerler",
     ylab = "Artiklar",
     main = "Artiklar - Tahminler",
     pch = 19)

abline(h = 0, col = "red", lwd = 2)

plot(model3, which = 3)

par(mfrow = c(1,1))

install.packages("lmtest")
library(lmtest)

bptest(model3)


  # 10. Oz iliski incelemesi
  
  # Artiklarin gozlem sirasina gore grafigi
  
  plot(residuals(model3),
       type = "b",
       pch = 19,
       xlab = "Gozlem Sirasi",
       ylab = "Artiklar",
       main = "Artiklarin Gozlem Sirasina Gore Dagilimi")
  
  abline(h = 0, col = "red", lwd = 2)
  
  # Durbin-Watson testi
  
  dwtest(model3, alternative = "two.sided")
  
  install.packages("car")
  warnings()
  library(car)  
  options(timeout = 1200)
  
  install.packages("car",
                   repos = "https://cloud.r-project.org",
                   type = "binary")  
  library(car)

  # 11. Coklu dogrusal baglanti incelemesi
  
  library(car)
  
  # 11.1. Korelasyon matrisi
  
  round(cor(veri3[,2:4]), 4)
  
  # 11.2. VIF ve GVIF degerleri
  
  vif_sonuc <- car::vif(model3)
  
  round(vif_sonuc, 4)
  
  # 11.3. Tolerans degerleri
  
  tolerans <- 1 / vif_sonuc[1:3, "GVIF"]
  
  round(tolerans, 4)
  
  # 11.4. Ozdegerler ve kosul indeksleri
  
  # Model matrisi
  X <- model.matrix(model3)[,-1]
  
  # Korelasyon matrisi
  R <- cor(X)
  
  # Ozdegerler
  ozdeger <- eigen(R)$values
  
  # Kosul indeksleri
  kosul_indeksi <- sqrt(max(ozdeger) / ozdeger)
  
  # Sonuclar
  round(cbind(ozdeger, kosul_indeksi), 4)
  
  # En buyuk kosul indeksi
  max(kosul_indeksi)
  
  round(cor(veri3[,2:4]), 4)
  
  
  # 12. Uyum kestirimi
  
  # Birinci gozlemin secilmesi
  gozlem1 <- veri3[1, ]
  
  gozlem1
  
  # Uyum kestirimi
  uyum <- predict(model3, newdata = gozlem1)
  
  uyum
  
  # Gercek deger
  gercek <- gozlem1$y
  
  gercek
  
  # Artik degeri
  artik <- gercek - uyum
  
  artik
  
  
  # 13. On kestirim
  
  # Yeni gozlemin olusturulmasi
  
  yeni_gozlem <- data.frame(
    x1 = 7,
    x2 = 4,
    x3 = 6,
    x4 = factor(2, levels = levels(veri3$x4))
  )
  
  yeni_gozlem
  
  # On kestirim
  
  on_kestirim <- predict(model3,
                         newdata = yeni_gozlem)
  
  on_kestirim
  
  
  # 14. Yuzde 95 guven araliklari
  
  # Uyum kestirimi icin guven araligi
  
  guven1 <- predict(model3,
                    newdata = gozlem1,
                    interval = "confidence",
                    level = 0.95)
  
  round(guven1, 4)
  
  # Yeni gozlem icin guven araligi
  
  guven2 <- predict(model3,
                    newdata = yeni_gozlem,
                    interval = "confidence",
                    level = 0.95)
  
  round(guven2, 4)
  
  
  # 15. Degisken secim yontemleri
  
  # Bos model
  bos_model <- lm(y ~ 1, data = veri3)
  
  # Tam model
  tam_model <- lm(y ~ x1 + x2 + x3 + x4,
                  data = veri3)
  
  # 15.1. Ileriye dogru secim
  
  ileri_model <- step(bos_model,
                      scope = list(
                        lower = formula(bos_model),
                        upper = formula(tam_model)
                      ),
                      direction = "forward",
                      trace = 1)
  
  summary(ileri_model)
  
  # 15.2. Geriye dogru eleme
  
  geri_model <- step(tam_model,
                     direction = "backward",
                     trace = 1)
  
  summary(geri_model)
  
  # 15.3. Adimsal secim
  
  adimsal_model <- step(bos_model,
                        scope = list(
                          lower = formula(bos_model),
                          upper = formula(tam_model)
                        ),
                        direction = "both",
                        trace = 1)
  
  summary(adimsal_model)
  
  
  # 15.4. Tum alt modeller yontemi
  
  degiskenler <- c("x1", "x2", "x3", "x4")
  
  modeller <- list()
  
  modeller[[1]] <- bos_model
  
  for(i in 1:4){
    
    kombinasyon <- combn(degiskenler, i,
                         simplify = FALSE)
    
    for(j in kombinasyon){
      
      formul <- reformulate(j, response = "y")
      
      modeller[[length(modeller)+1]] <-
        lm(formul, data = veri3)
      
    }
  }
  
  # Model sayisi
  length(modeller)
  
  # Model secim kriterlerinin hesaplanmasi
  
  n <- nrow(veri3)
  
  MSE_tam <- deviance(tam_model) /
    df.residual(tam_model)
  
  sonuclar <- data.frame()
  
  for(i in 1:length(modeller)){
    
    m <- modeller[[i]]
    
    p <- length(coef(m))
    
    Cp <- deviance(m) / MSE_tam - n + 2*p
    
    sonuclar <- rbind(sonuclar,
                      data.frame(
                        Model = i,
                        Degiskenler = paste(
                          attr(terms(m), "term.labels"),
                          collapse = "+"
                        ),
                        R2 = round(summary(m)$r.squared, 4),
                        Adj_R2 = round(summary(m)$adj.r.squared, 4),
                        AIC = round(extractAIC(m)[2], 3),
                        BIC = round(extractAIC(m, k = log(n))[2], 3),
                        Cp = round(Cp, 3)
                      )
    )
  }
  
  sonuclar$Degiskenler[1] <- "Sabit"
  
  print(sonuclar)
  
  
  # 16. Ridge regresyon
  
  library(MASS)
  
  # Lambda degerlerinin belirlenmesi
  
  lambda <- seq(0, 100, by = 0.1)
  
  # Ridge regresyon modelinin kurulmasi
  
  ridge_model <- lm.ridge(
    y ~ x1 + x2 + x3 + x4,
    data = veri3,
    lambda = lambda
  )
  
  # Lambda secimi
  
  select(ridge_model)
  
  # En kucuk GCV degerine sahip lambda
  
  optimal_lambda <- ridge_model$lambda[
    which.min(ridge_model$GCV)
  ]
  
  optimal_lambda
  
  # Ridge regresyon katsayilari
  
  coef(ridge_model)[which.min(ridge_model$GCV), ]
  
  
  # Ridge izi grafigi
  
  matplot(ridge_model$lambda,
          t(ridge_model$coef),
          type = "l",
          lty = 1,
          lwd = 2,
          col = c("red", "blue", "darkgreen",
                  "purple", "orange"),
          xlab = "Lambda",
          ylab = "Olceklenmis Katsayilar",
          main = "Ridge Izi Grafigi")
  
  legend("topright",
         legend = rownames(ridge_model$coef),
         col = c("red", "blue", "darkgreen",
                 "purple", "orange"),
         lty = 1,
         lwd = 2,
         cex = 0.8)
  
  # Analizde kullanilan son veri setinin kaydedilmesi
  
  write.table(veri3,
              file = "Sinan_Keskin.txt",
              row.names = FALSE,
              col.names = TRUE,
              quote = FALSE,
              sep = "\t")
  
  # Veri boyutunun kontrolu
  
  dim(veri3)
  
  # Dosyanin kaydedildigi klasor
  
  getwd()