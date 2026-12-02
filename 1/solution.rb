# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)
counts = {}

input.each { |i|
  if counts.key?(i)
    counts[i] += 1
  else
    counts[i] = 1
  end
}

sorted = counts.sort_by { |_, v| v }.reverse
puts "Part 1"
puts sorted[0][0].to_i * sorted[1][0].to_i * sorted[2][0].to_i

puts "Part 2"
puts sorted[-1][0].to_i * sorted[-2][0].to_i * sorted[-3][0].to_i


