def fibs(numberOfIterations)
  return [] if numberOfIterations <= 0
  return [0] if numberOfIterations == 1

  sequence = [0, 1]
  while sequence.length < numberOfIterations
    next_number = sequence[-1] + sequence[-2]
    sequence << next_number
  end

  sequence
end

def fibs_rec(numberOfIterations, sequence = [0, 1])
  puts 'This was printed recursively'
  return [] if numberOfIterations == 0
  return [0] if numberOfIterations == 1
  return sequence[0, numberOfIterations] if sequence.length >= numberOfIterations
  
  fibs_rec(numberOfIterations, sequence << sequence[-1] + sequence[-2])
end

print "Enter number of iterations: "
num = gets.chomp
puts "fibs() Result:"
print fibs(num.to_i)
puts ""
puts "fibs_rec() Result:"
print fibs_rec(num.to_i)
puts ""