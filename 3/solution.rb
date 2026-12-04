# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)
input = input.map { |line| line.split('') }

squares = 0
length = input.length

def in_bounds?(x,y, length)
  0 <= x && x < length && 0 <= y && y < length
end

for i in 0...input.length
  line = input[i]
  for j in 0...line.length
    for size in 1...[input.length - i, line.length - j].min
      for skew in 0...size
        if in_bounds?(i, j + skew, length) && in_bounds?(i + skew, j + size, length) && in_bounds?(i + size, j + size - skew, length) && in_bounds?(i + size - skew, j, length)
          if input[i][j + skew] == '#' && input[i + skew][j + size] == '#' && input[i + size][j + size - skew] == '#' && input[i + size - skew][j] == '#'
            # print i, j, size, skew, "\n"
            squares += 1
            # pp [i,j,squares]
          end
        end
      end
    end
  end
end

print squares, ' squares'

