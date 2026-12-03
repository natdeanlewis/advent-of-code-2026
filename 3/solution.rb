# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/test_input.txt', chomp: true)
input = input.map { |line| line.split('') }

squares = 0

def in_bounds?(x,y)
  input = File.readlines(File.dirname(__FILE__) + '/test_input.txt', chomp: true)
  input = input.map { |line| line.split('') }

  0 <= x && x < input.length && 0 <= y && y < input[0].length
end

for i in 0...input.length
  line = input[i]
  for j in 0...line.length
    for size in 1...[input.length - i, line.length - j].min
      for skew in 0...(input.length - i)
        print i, j, size, skew, "\n"
        if in_bounds?(i, j + skew) && in_bounds?(i + skew, j + size) && in_bounds?(i + size, j + size - skew) && in_bounds?(i - skew, j)
          if input[i][j + skew] == '#' && input[i + skew][j + size] == '#' && input[i + size][j + size - skew] == '#' && input[i - skew][j] == '#'
            squares += 1
          end
        end
      end
    end
  end
end

print squares, ' squares'

