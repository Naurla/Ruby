# =============================================================
#  LESSON 07 — ARRAYS
#  An array is an ordered list that holds multiple values.
#  Each item has a position called an INDEX (starting at 0).
# =============================================================

# -----------------------------------------------------------------
# CREATING ARRAYS
# -----------------------------------------------------------------
numbers = [10, 20, 30, 40, 50]
fruits  = ["Apple", "Banana", "Cherry", "Durian"]
mixed   = [1, "hello", true, 3.14, nil]   # can hold any types
empty   = []                               # empty array

puts numbers.inspect   # [10, 20, 30, 40, 50]
puts fruits.inspect
puts mixed.inspect

# Shortcut for arrays of strings (no quotes needed)
colors = %w[red green blue yellow]
puts colors.inspect    # ["red", "green", "blue", "yellow"]

# -----------------------------------------------------------------
# ACCESSING ELEMENTS  — use index in brackets []
# Index starts at 0 (first item)
# -----------------------------------------------------------------
puts "\n--- Accessing ---"
puts fruits[0]   # Apple   (first element)
puts fruits[1]   # Banana
puts fruits[3]   # Durian  (last element)

# Negative index counts from the END
puts fruits[-1]  # Durian  (last)
puts fruits[-2]  # Cherry  (second to last)

# Out of range returns nil — no crash
puts fruits[99].inspect  # nil

# -----------------------------------------------------------------
# ACCESSING — RANGE SLICING  — grab multiple items at once
# -----------------------------------------------------------------
puts "\n--- Slicing ---"
puts fruits[1..3].inspect    # ["Banana", "Cherry", "Durian"]  (includes index 3)
puts fruits[1...3].inspect   # ["Banana", "Cherry"]            (stops before index 3)
puts fruits[0, 2].inspect    # ["Apple", "Banana"]             (start at 0, grab 2)

# .first and .last shortcuts
puts fruits.first            # Apple  (same as fruits[0])
puts fruits.last             # Durian (same as fruits[-1])
puts fruits.first(2).inspect # ["Apple", "Banana"]  — first 2 items
puts fruits.last(2).inspect  # ["Cherry", "Durian"] — last 2 items

# .fetch — safer version of [] — shows a clear error if index is missing
puts fruits.fetch(1)           # Banana
puts fruits.fetch(99, "N/A")   # N/A  (default returned instead of crash)

# .sample — pick one random element
puts fruits.sample             # different result each run

# .shuffle — return all items in random order
puts fruits.shuffle.inspect    # e.g. ["Durian", "Apple", "Cherry", "Banana"]

# -----------------------------------------------------------------
# CHANGING ELEMENTS
# -----------------------------------------------------------------
puts "\n--- Changing ---"
fruits[1] = "Blueberry"
puts fruits.inspect    # ["Apple", "Blueberry", "Cherry", "Durian"]

# -----------------------------------------------------------------
# ADDING ELEMENTS
# -----------------------------------------------------------------
puts "\n--- Adding ---"
fruits.push("Elderberry")    # add to the END
fruits << "Fig"              # << also adds to the end
fruits.unshift("Avocado")    # add to the FRONT
fruits.insert(2, "Coconut")  # add at a specific index

puts fruits.inspect

# -----------------------------------------------------------------
# REMOVING ELEMENTS
# -----------------------------------------------------------------
puts "\n--- Removing ---"
fruits.pop              # removes the LAST element
fruits.shift            # removes the FIRST element
fruits.delete("Fig")    # removes by value
fruits.delete_at(1)     # removes by index

puts fruits.inspect

# -----------------------------------------------------------------
# ARRAY INFO
# -----------------------------------------------------------------
puts "\n--- Info ---"
nums = [5, 3, 8, 1, 9, 2, 7]

puts nums.length      # 7     — number of items
puts nums.first       # 5     — first element
puts nums.last        # 7     — last element
puts nums.min         # 1     — smallest value
puts nums.max         # 9     — largest value
puts nums.sum         # 35    — total of all values
puts nums.include?(9) # true  — does it contain 9?
puts nums.include?(99)# false
puts nums.empty?      # false — is the array empty?

# -----------------------------------------------------------------
# MORE INFO METHODS
# -----------------------------------------------------------------
puts "\n--- More Info ---"
data = [3, 1, 4, 1, 5, 9, 2, 6, 5, 3]

puts data.count(5)               # 2     — how many times does 5 appear?
puts data.tally.inspect          # {3=>2, 1=>2, ...} — count every value
puts data.any?  { |n| n > 8 }   # true  — is ANY element greater than 8?
puts data.all?  { |n| n > 0 }   # true  — are ALL elements greater than 0?
puts data.none? { |n| n < 0 }   # true  — are NO elements less than 0?

# -----------------------------------------------------------------
# SORTING & ORDERING
# -----------------------------------------------------------------
puts "\n--- Sorting ---"
puts nums.sort.inspect            # [1, 2, 3, 5, 7, 8, 9]  ascending
puts nums.sort.reverse.inspect    # [9, 8, 7, 5, 3, 2, 1]  descending
puts nums.reverse.inspect         # original order reversed

# sort! changes the original array
nums.sort!
puts nums.inspect

# Sort by a custom rule
words = ["banana", "apple", "cherry", "date"]
puts words.sort.inspect                        # alphabetical
puts words.sort_by { |w| w.length }.inspect   # shortest to longest

# -----------------------------------------------------------------
# SEARCHING
# -----------------------------------------------------------------
puts "\n--- Searching ---"
puts data.find       { |n| n > 4 }   # 5  — first element greater than 4
puts data.find_index { |n| n > 4 }   # 4  — index of that first match
puts data.index(9)                    # 5  — index of value 9
puts words.grep(/^a/).inspect         # ["apple"] — items matching the pattern

# -----------------------------------------------------------------
# LOOPING THROUGH ARRAYS
# -----------------------------------------------------------------
puts "\n--- Looping ---"
animals = ["Cat", "Dog", "Elephant", "Fox"]

# .each — visit every item
animals.each do |animal|
  puts animal
end

# .each_with_index — get item and its index
animals.each_with_index do |animal, index|
  puts "#{index}: #{animal}"
end

# -----------------------------------------------------------------
# TRANSFORMING ARRAYS
# -----------------------------------------------------------------
puts "\n--- Transform ---"
numbers = [1, 2, 3, 4, 5]

doubled = numbers.map    { |n| n * 2 }     # new array — transform every item
evens   = numbers.select { |n| n.even? }   # keep only even numbers
odds    = numbers.reject { |n| n.even? }   # remove even numbers

puts doubled.inspect   # [2, 4, 6, 8, 10]
puts evens.inspect     # [2, 4]
puts odds.inspect      # [1, 3, 5]

total = numbers.reduce(0) { |sum, n| sum + n }  # add everything up
puts total             # 15

# -----------------------------------------------------------------
# CLEANING ARRAYS
# -----------------------------------------------------------------
puts "\n--- Cleaning ---"
with_nils = [1, nil, 2, nil, 3]
with_dupes = [1, 2, 2, 3, 3, 3]
nested = [[1, 2], [3, 4]]

puts with_nils.compact.inspect    # [1, 2, 3]        — remove nil values
puts with_dupes.uniq.inspect      # [1, 2, 3]        — remove duplicates
puts nested.flatten.inspect       # [1, 2, 3, 4]     — collapse nested arrays

# -----------------------------------------------------------------
# COMBINING ARRAYS
# -----------------------------------------------------------------
puts "\n--- Combining ---"
puts ([1, 2, 3] + [4, 5, 6]).inspect    # [1,2,3,4,5,6] — join two arrays
puts ([1, 2, 3, 2] - [2, 3]).inspect    # [1]            — remove matching items
puts ([1, 2, 3] & [2, 3, 4]).inspect    # [2, 3]         — common items only
puts ([1, 2, 3] | [2, 3, 4]).inspect    # [1, 2, 3, 4]   — all unique items combined

# -----------------------------------------------------------------
# JOINING ARRAYS INTO A STRING
# -----------------------------------------------------------------
puts "\n--- Join ---"
phrase = ["Ruby", "is", "fun"]
puts phrase.join(" ")    # Ruby is fun
puts phrase.join(", ")   # Ruby, is, fun
puts phrase.join("-")    # Ruby-is-fun

# -----------------------------------------------------------------
# MULTI-DIMENSIONAL ARRAYS (array of arrays)
# -----------------------------------------------------------------
puts "\n--- 2D Array ---"
matrix = [
  [1, 2, 3],
  [4, 5, 6],
  [7, 8, 9]
]

puts matrix[0].inspect   # [1, 2, 3]
puts matrix[1][2]        # 6  (row 1, column 2)

# Print every cell
matrix.each do |row|
  row.each do |cell|
    print "#{cell} "
  end
  puts   # new line after each row
end

puts "End of Arrays lesson."
