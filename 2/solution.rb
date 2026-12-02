# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)[0]

# roygbv
# 012345

def solve(input)
  pos = 0
  total = 0
  loop = "roygbv"

  input.split("").each do |target_char|
    target_code = loop.index(target_char)

    if pos < target_code
      total += target_code - pos
    else
      total += loop.length - (pos - target_code)
    end

    pos = target_code
  end

  return total
end

puts 'Part 1: ', solve(input)

input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)[0]

rs = input.count('r')
os = input.count('o')
ys = input.count('y')
gs = input.count('g')
bs = input.count('b')
vs = input.count('v')

sorted_input = 'r' * rs + 'v' * vs + 'b' * bs + 'g' * gs + 'y' * ys + 'o' * os

puts sorted_input

puts 'Part 2: ', solve(sorted_input)

# ROYBGV -> RVGBYO