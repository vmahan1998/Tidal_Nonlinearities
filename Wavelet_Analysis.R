# Install and load the "wavelets" package
install.packages("waveslim")
#library(wavelets)
library(waveslim)

# Generate example data
#x <- rnorm(100)
x <- read.csv("/Users/RDEL1VMM/Documents/PhD Project Scoping/Tidal_Nonlinearities/Practice_WLdata.csv")

# Extract the water level column from the data (assuming it's named "water_level")
water_level <- as.matrix(x$Verified..ft.)

n <- length(water_level)
n_pow2 <- 2^ceiling(log2(n))

# Pad the data with zeros
padded_data <- c(water_level, rep(0, n_pow2 - n))

# Perform wavelet analysis
ywd <- wd(padded_data, filter.number = 1, family = "DaubExPhase")
summary(ywd)

# Plot the wavelet power spectrum
plot(ywd)

# Extract the wavelet coefficients
wavelet_coefs <- coef(ywd)

# Perform inverse discrete wavelet transform (ICWT) to reconstruct the signal
#reconstructed_signal <- wavelets:: (ywd)
# Set the parameters for the wavelet transform
filter.number <- 1
family <- "DaubExPhase"

# Reconstruct the wave signal
reconstructed_signal <- wavelets::idwt(ywd)

# Plot the reconstructed signal
#plot(reconstructed_signal, type = "l", main = "Reconstructed Signal")
# Plot the original signal and the reconstructed signal
plot(water_level, type = "l", col = "blue", main = "Original Signal")
lines(reconstructed_signal, col = "red")
legend("topleft", legend = c("Original Signal", "Reconstructed Signal"), col = c("blue", "red"), lty = 1)
