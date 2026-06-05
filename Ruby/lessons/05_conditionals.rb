# =============================================================
#  LESSON 05 — CONDITIONALS (if / elsif / else / unless / case)
#  Make decisions in your code based on conditions.
# =============================================================

# -----------------------------------------------------------------
# BASIC IF STATEMENT
# -----------------------------------------------------------------
temperature = 35

if temperature > 30
  puts "It's hot outside!"
end

# -----------------------------------------------------------------
# IF / ELSE
# -----------------------------------------------------------------
score = 75

if score >= 75
  puts "You passed!"
else
  puts "You failed. Try again."
end

# -----------------------------------------------------------------
# IF / ELSIF / ELSE   — check multiple conditions
# -----------------------------------------------------------------
grade = 88

if grade >= 90
  puts "Excellent! — A"
elsif grade >= 80
  puts "Great! — B"
elsif grade >= 70
  puts "Good — C"
elsif grade >= 60
  puts "Needs Improvement — D"
else
  puts "Failed — F"
end

# -----------------------------------------------------------------
# UNLESS  — opposite of if  (runs when condition is FALSE)
# -----------------------------------------------------------------
logged_in = false

unless logged_in
  puts "Please log in to continue."
end

# Same as:  if !logged_in

# -----------------------------------------------------------------
# ONE-LINE (INLINE) CONDITIONALS
# -----------------------------------------------------------------
age = 20
puts "Adult"   if age >= 18
puts "Minor"   unless age >= 18

# -----------------------------------------------------------------
# TERNARY OPERATOR  — compact if/else on one line
#   condition ? value_if_true : value_if_false
# -----------------------------------------------------------------
number = 7
result = number.even? ? "Even" : "Odd"
puts result   # Odd

# -----------------------------------------------------------------
# CASE / WHEN  — like a switch statement
# -----------------------------------------------------------------
day = "Monday"

case day
when "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"
  puts "#{day} — It's a weekday."
when "Saturday", "Sunday"
  puts "#{day} — It's the weekend!"
else
  puts "Unknown day."
end

# Case with ranges
age = 16

case age
when 0..12
  puts "Child"
when 13..17
  puts "Teenager"
when 18..64
  puts "Adult"
when 65..Float::INFINITY
  puts "Senior"
end

puts "End of Conditionals lesson."
