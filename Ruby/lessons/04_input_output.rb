# =============================================================
#  LESSON 04 — INPUT & OUTPUT
#  How Ruby talks to the user (output) and listens (input).
# =============================================================

# -----------------------------------------------------------------
# OUTPUT  — displaying things on screen
# -----------------------------------------------------------------

# puts  → prints text and adds a newline at the end
=begin
puts "Hello, World!"
puts "This is on a new line."

# print → prints text WITHOUT adding a newline
print "Name: "
print "Ruby\n"   # \n is a manual newline character

# p  → prints the raw value, useful for debugging
p "Hello"        # prints: "Hello"  (with quotes)
p 42             # prints: 42
p [1, 2, 3]      # prints: [1, 2, 3]

# printf → formatted output (similar to C/Java)
printf("Name: %s, Age: %d, GPA: %.2f\n", "Ana", 18, 98.5)
# %s = string  |  %d = integer  |  %.2f = float with 2 decimal places
=end

# -----------------------------------------------------------------
# INPUT  — reading something the user types
# -----------------------------------------------------------------

# gets        → reads a full line of text from the keyboard
# gets.chomp  → same, but removes the newline character at the end
#               (ALWAYS use .chomp, otherwise you get a \n in your value)

# To run a demo block: delete the =begin and =end lines around it.


print "What is your name? "
name = gets.chomp
puts "Hello, #{name}!"


=begin
print "How old are you? "
age = gets.chomp.to_i    # .to_i converts the text to an Integer
puts "You are #{age} years old."
puts "In 10 years you will be #{age + 10}."
=end

=begin
print "Enter a decimal number: "
num = gets.chomp.to_f    # .to_f converts the text to a Float
puts "Double that: #{num * 2}"
=end

# -----------------------------------------------------------------
# TYPE CONVERSION  — changing between data types
# -----------------------------------------------------------------
=begin
puts "\n--- Type Conversion ---"

puts "42".to_i        # String  → Integer   → 42
puts "3.14".to_f      # String  → Float     → 3.14
puts 100.to_s         # Integer → String    → "100"
puts 7.9.to_i         # Float   → Integer   → 7  (truncates, no rounding)
puts "hello".to_i     # Non-numeric string  → 0
puts "123abc".to_i    # Stops at first non-digit → 123

# -----------------------------------------------------------------
# USEFUL STRING METHODS FOR OUTPUT
# -----------------------------------------------------------------
puts "\n--- String Methods ---"
text = "hello world"

puts text.upcase          # HELLO WORLD
puts text.capitalize      # Hello world
puts text.reverse         # dlrow olleh
puts text.length          # 11
puts text.include?("world") # true
puts text.gsub("world", "Ruby") # hello Ruby  (find & replace)
puts text.split(" ").inspect    # ["hello", "world"]

puts "End of Input & Output lesson."
=end