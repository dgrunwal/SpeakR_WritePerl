# ch14_football_ml.R - Chapter 14, in R.
# Run from the code folder: Rscript ch14_football_ml.R
# Companion to ch14_football_ml.pl.
# Checked with R 4.3.3.
training <- data.frame(
  yards  = c(200, 250, 300, 350, 400),
  points = c(10, 15, 20, 25, 30))
model <- lm(points ~ yards, data = training)
test  <- data.frame(yards = 450)
prediction <- predict(model, test)
cat("Offensive yards: 450\n")
cat(sprintf("Predicted points: %.2f\n", prediction[1]))
