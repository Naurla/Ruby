# =============================================================
#  LESSON 02 — VARIABLES & DATA TYPES
#  Variables are containers that store values.
#  Ruby figures out the type automatically (no need to declare it).
# =============================================================

# -----------------------------------------------------------------
# STRINGS  — text surrounded by quotes
# -----------------------------------------------------------------
name    = "Ruby"          # double quotes
greeting = 'Hello!'       # single quotes also work

puts name
puts greeting
puts "Language: " + name  # joining two strings = concatenation

# -----------------------------------------------------------------
# INTEGERS  — whole numbers (no decimal point)
# -----------------------------------------------------------------
age    = 17
score  = 100
year   = 2026

puts age
puts year

# -----------------------------------------------------------------
# FLOATS  — numbers WITH a decimal point
# -----------------------------------------------------------------
price   = 9.99
average = 87.5

puts price
puts average

# -----------------------------------------------------------------
# BOOLEANS  — only two possible values: true or false
# -----------------------------------------------------------------
is_student  = true
is_teacher  = false

puts is_student
puts is_teacher

# -----------------------------------------------------------------
# NIL  — represents "nothing" or "no value"
# -----------------------------------------------------------------
empty_box = nil
puts empty_box.inspect   # prints: nil

# -----------------------------------------------------------------
# CHECKING THE TYPE OF A VARIABLE
# -----------------------------------------------------------------
puts name.class     # String
puts age.class      # Integer
puts price.class    # Float
puts is_student.class  # TrueClass

# -----------------------------------------------------------------
# MULTIPLE ASSIGNMENT  — assign several variables at once
# -----------------------------------------------------------------
x, y, z = 1, 2, 3
puts x
puts y
puts z

# -----------------------------------------------------------------
# STRING INTERPOLATION  — embed a variable inside a string
# Use #{ } inside double-quoted strings
# -----------------------------------------------------------------
student = "Maria"
grade   = 95
puts "#{student} scored #{grade} points!"   # cleaner than concatenation

puts "End of Variables & Data Types lesson."
