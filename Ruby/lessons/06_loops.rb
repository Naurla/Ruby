# =============================================================
#  LESSON 06 — LOOPS
#  Loops repeat a block of code multiple times.
# =============================================================

# -----------------------------------------------------------------
# TIMES LOOP  — repeat exactly N times
# The simplest loop in Ruby.
# -----------------------------------------------------------------
puts "--- .times ---"
5.times do
  puts "Hello!"
end

# With a counter variable (starts at 0)
5.times do |i|
  puts "Iteration #{i}"   # 0, 1, 2, 3, 4
end

# -----------------------------------------------------------------
# WHILE LOOP  — repeat WHILE a condition is true
# -----------------------------------------------------------------
puts "\n--- while ---"
count = 1

while count <= 5
  puts "Count: #{count}"
  count += 1    # don't forget to update, or it loops forever!
end

# -----------------------------------------------------------------
# UNTIL LOOP  — repeat UNTIL a condition becomes true
# (opposite of while)
# -----------------------------------------------------------------
puts "\n--- until ---"
number = 10

until number <= 0
  puts "Number: #{number}"
  number -= 3
end

# -----------------------------------------------------------------
# FOR LOOP  — loop over a range or collection
# -----------------------------------------------------------------
puts "\n--- for/in with a range ---"
for i in 1..5       # 1..5 includes 5
  puts "i = #{i}"
end

puts "\n--- for/in with a range (exclusive) ---"
for i in 1...5      # 1...5 excludes 5
  puts "i = #{i}"
end

# -----------------------------------------------------------------
# LOOP DO  — infinite loop (must use break to exit)
# -----------------------------------------------------------------
puts "\n--- loop do ---"
x = 0

loop do
  puts "x = #{x}"
  x += 1
  break if x >= 3   # exit the loop when condition is met
end

# -----------------------------------------------------------------
# EACH  — iterate over a collection (most Ruby-like way)
# -----------------------------------------------------------------
puts "\n--- .each on a range ---"
(1..5).each do |n|
  puts "n = #{n}"
end

puts "\n--- .each on an array ---"
fruits = ["Apple", "Banana", "Cherry"]
fruits.each do |fruit|
  puts fruit
end

# -----------------------------------------------------------------
# NEXT  — skip the current iteration (like 'continue' in other languages)
# -----------------------------------------------------------------
puts "\n--- next (skip evens) ---"
(1..8).each do |n|
  next if n.even?    # skip even numbers
  puts n             # only prints odd numbers
end

# -----------------------------------------------------------------
# BREAK  — exit the loop early
# -----------------------------------------------------------------
puts "\n--- break (stop at 5) ---"
(1..10).each do |n|
  break if n > 5
  puts n
end

# -----------------------------------------------------------------
# UPTO / DOWNTO  — count up or down between two numbers
# -----------------------------------------------------------------
puts "\n--- upto ---"
1.upto(5) { |i| print "#{i} " }
puts

puts "\n--- downto ---"
5.downto(1) { |i| print "#{i} " }
puts

# -----------------------------------------------------------------
# STEP  — loop with a custom step/increment
# -----------------------------------------------------------------
puts "\n--- step ---"
1.step(10, 2) { |i| print "#{i} " }   # 1 3 5 7 9
puts

puts "End of Loops lesson."
