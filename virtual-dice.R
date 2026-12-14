## Program Virtual Dice
die <- 1:6

# Inner matrix multiplication
die %*% die

# Outer matrix multiplication
die %o% die

# Roll the die using sample()
die <- sample(1:6, 1) # Tells which set of values to choose from (die) and how many elements to return (1).
die

# Roll two dice using sample()
dice <- sample(x = 1:6, size = 2, replace = TRUE) # Samples *with replacement*, emulating two independent dice.
dice
sum(dice)

# Create roll() function
roll <- function() {
  die <- 1:6
  dice <- sample(x = die, size = 2, replace = TRUE)
  sum(dice)
}

roll()

# Create roll2 function that can take dice of user-defined size
roll2 <- function(bones = 1:6) { # Sets a default value for bones that can be overriden by the user
  dice <- sample(x = bones, size = 2, replace = TRUE)
  sum(dice)
}

roll2(1:20)

# Replicate rolling the dice 10,000 times and plot a histogram
rolls <- replicate(10000, roll())
qplot(rolls, binwidth = 1)

# Weight the dice by giving every value <6 a probability of 1/8 instead of 1/6 and give six a probability of 3/8.
weighted_dice <- sample(x = c(1, 2, 3, 4, 5, 6, 6, 6), size = 2, replace = TRUE)

# Alternative approach: changing the probability values within sample()
weighted_dice2 <- sample(x = 1:6, size = 2, replace = TRUE, prob = c(1/8, 1/8, 1/8, 1/8, 1/8, 3/8))

roll3 <- function() {
  die <- c(1, 2, 3, 4, 5, 6, 6, 6)
  dice <- sample(x = die, size = 2, replace = TRUE)
  sum(dice)
}

# Histogram of values using weighted dice
weighted_rolls <- replicate(10000, roll3())
qplot(weighted_rolls, binwidth = 1)
