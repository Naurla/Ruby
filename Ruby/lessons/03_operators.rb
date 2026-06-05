# =============================================================
#  LESSON 03 — OPERATORS
#  Operators let us perform operations on values.
# =============================================================

# -----------------------------------------------------------------
# ARITHMETIC OPERATORS  — math operations
# -----------------------------------------------------------------
a = 20
b = 6

puts "--- Arithmetic ---"
puts a + b   # Addition       → 26
puts a - b   # Subtraction    → 14
puts a * b   # Multiplication → 120
puts a / b   # Division       → 3  (integer division, drops remainder)
puts a % b   # Modulus        → 2  (remainder of 20 ÷ 6)
puts a ** b  # Exponent       → 64000000

# Float division — add .0 to get a decimal result
puts 20.0 / 6   # → 3.3333...

# -----------------------------------------------------------------
# COMPARISON OPERATORS  — always return true or false
# -----------------------------------------------------------------
puts "\n--- Comparison ---"
puts 10 == 10   # Equal to         → true   (== checks, = assigns)
puts 10 != 5    # Not equal to     → true
puts 10 >  5    # Greater than     → true
puts 10 <  5    # Less than        → false
puts 10 >= 10   # Greater or equal → true
puts 10 <= 9    # Less or equal    → false

# -----------------------------------------------------------------
# LOGICAL OPERATORS  — combine true/false values
# -----------------------------------------------------------------
puts "\n--- Logical ---"
puts true && false   # AND → both must be true  → false
puts true || false   # OR  → one must be true   → true
puts !true           # NOT → flips the value    → false

# Same logic written in plain English
puts true and false  # same as &&
puts true or  false  # same as ||
puts not true        # same as !

# -----------------------------------------------------------------
# ASSIGNMENT OPERATORS  — update a variable
# -----------------------------------------------------------------
puts "\n--- Assignment ---"
x = 10
puts x      # 10

x += 5      # x = x + 5
puts x      # 15

x -= 3      # x = x - 3
puts x      # 12

x *= 2      # x = x * 2
puts x      # 24

x /= 4      # x = x / 4
puts x      # 6

x **= 2     # x = x ** 2
puts x      # 36

x %= 10     # x = x % 10
puts x      # 6

# -----------------------------------------------------------------
# STRING OPERATORS
# -----------------------------------------------------------------
puts "\n--- String ---"
first = "Hello"
last  = "World"

puts first + " " + last   # joins strings  → Hello World
puts first * 3             # repeats string → HelloHelloHello

# -----------------------------------------------------------------
# SPACESHIP OPERATOR  <=>  — returns -1, 0, or 1
# Useful for sorting
# -----------------------------------------------------------------
puts "\n--- Spaceship ---"
puts (5  <=> 10)   # -1  (left is smaller)
puts (10 <=> 10)   #  0  (equal)
puts (15 <=> 10)   #  1  (left is bigger)

# -----------------------------------------------------------------
# OPERATOR SYMBOLS — all in one place
# -----------------------------------------------------------------
puts "\n--- All Operator Symbols ---"

# Arithmetic
puts 10 + 3    # +  addition     → 13
puts 10 - 3    # -  subtraction  → 7
puts 10 * 3    # *  multiply     → 30
puts 10 / 3    # /  divide       → 3  (integer)
puts 10.0 / 3  # /  divide float → 3.333...
puts 10 % 3    # %  remainder    → 1
puts 2 ** 8    # ** power        → 256

# Comparison
puts 10 >  5   # >  greater than     → true
puts 10 <  5   # <  less than        → false
puts 10 >= 10  # >= greater or equal → true
puts 10 <= 9   # <= less or equal    → false
puts 10 == 10  # == equal to         → true
puts 10 != 5   # != not equal to     → true
puts 5 <=> 10  # <=> spaceship       → -1

# Logical
puts true && false   # && AND → false
puts true || false   # || OR  → true
puts !true           # !  NOT → false

# -----------------------------------------------------------------
# PRACTICAL EXAMPLES — operators in real use
# -----------------------------------------------------------------
puts "\n--- Practical Examples ---"

age   = 20
score = 85

puts age >= 18   # true  — is this person an adult?
puts score > 90  # false — did they score above 90?

puts age >= 18 && score > 70   # true  — adult AND passing score
puts age < 18  || score > 70   # true  — minor OR passing score

if age >= 18
  puts "Adult"
else
  puts "Minor"
end

if score >= 90
  puts "Grade: A"
elsif score >= 80
  puts "Grade: B"
else
  puts "Grade: C or below"
end

puts "End of Operators lesson."
