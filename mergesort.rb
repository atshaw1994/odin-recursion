def merge_sort(arr = [])
  return arr if arr.length <= 1
  mid = arr.length / 2

  left_half = merge_sort(arr[0...mid])
  right_half = merge_sort(arr[mid...arr.length])

  merge(left_half, right_half)
end

def merge(left_half, right_half)
  sorted_array = []

  until left_half.empty? || right_half.empty?
    if left_half.first <= right_half.first
      sorted_array << left_half.shift
    else
      sorted_array << right_half.shift
    end
  end

  sorted_array + left_half + right_half
end

user_in = ""
iteration_number = 1
user_array = []
puts "Enter array one element at a time or 'x' to continue."
loop do
  print "Element #{iteration_number}: "
  user_in = gets.chomp
  break if user_in == "x"
  user_array << user_in.to_i
  iteration_number += 1
end
p merge_sort(user_array)
