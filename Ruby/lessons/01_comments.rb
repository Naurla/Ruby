# =============================================================
#  LESSON 01 — COMMENTS
#  Comments are notes for humans. Ruby ignores them completely.
# =============================================================

# This is a SINGLE-LINE comment.
# Anything after the '#' symbol on the same line is a comment.

puts "Hello, class!" # <-- you can also put a comment at the end of a line

# -----------------------------------------------------------------
# MULTI-LINE (BLOCK) COMMENTS
# Use  =begin  and  =end  to comment out many lines at once.
# =begin and =end must be at the very start of the line (no spaces).
# -----------------------------------------------------------------

=begin
  Everything in here is ignored by Ruby.
  You can write as many lines as you want.
  Great for longer explanations or disabling a block of code.
=end

puts "Comments don't affect the program output."

# -----------------------------------------------------------------
# WHY USE COMMENTS?
#   1. Explain what your code does
#   2. Leave reminders for yourself or teammates
#   3. Temporarily disable lines of code while testing
# -----------------------------------------------------------------

# TODO: Add more features later   <-- common comment pattern

puts "End of Comments lesson."
