#=====================================================
#  rps_game.rb  —  Rock Paper Scissors  (2 Players)
# =====================================================
 
# Step 1 — Variables
choices = ["rock", "paper", "scissors"]
 
score1 = 0
score2 = 0
round  = 1
 
# Step 2 — Player names
print "Player 1, enter your name: "
player1 = gets.chomp
 
print "Player 2, enter your name: "
player2 = gets.chomp
 
puts "\nWelcome #{player1} and #{player2}!"
puts "Best of 3 rounds wins!"
 
# Step 3 — Round loop
while round <= 3
  puts "\n--- Round #{round} ---"
 
  # Step 4 — Player 1 picks
  pick1 = ""   # declare before the loop so it is visible outside
  loop do
    print "#{player1}, choose (rock / paper / scissors): "
    pick1 = gets.chomp.downcase
    if choices.include?(pick1)
      break
    else
      puts "Invalid! Please type rock, paper, or scissors."
    end
  end
 
  # Step 5 — Hide Player 1's choice, Player 2 picks
  puts "\n" * 20
 
  pick2 = ""   # same rule — declare before the loop
  loop do
    print "#{player2}, choose (rock / paper / scissors): "
    pick2 = gets.chomp.downcase
    if choices.include?(pick2)
      break
    else
      puts "Invalid! Please type rock, paper, or scissors."
    end
  end
 
  # Step 6 — Reveal and judge
  puts "\n#{player1} chose: #{pick1}"
  puts "#{player2} chose: #{pick2}"
 
  if pick1 == pick2
    puts "Its a tie!"
 
  elsif (pick1 == "rock"     && pick2 == "scissors") ||
        (pick1 == "scissors" && pick2 == "paper")    ||
        (pick1 == "paper"    && pick2 == "rock")
    puts "#{player1} wins this round!"
    score1 += 1
 
  else
    puts "#{player2} wins this round!"
    score2 += 1
  end
 
  # Step 7 — Show score
  puts "\nScore:  #{player1} #{score1}  —  #{player2} #{score2}"
 
  round += 1
end
 
# Step 8 — Final result
puts "\n===== FINAL RESULT ====="
puts "#{player1}: #{score1} win(s)"
puts "#{player2}: #{score2} win(s)"
 
if score1 > score2
  puts "\nCHAMPION: #{player1}! Congratulations!"
elsif score2 > score1
  puts "\nCHAMPION: #{player2}! Congratulations!"
else
  puts "\nIts a tie overall! Well played both!"
end