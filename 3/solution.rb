# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)

input = input.map { |line| line.split('') }

squares = 0
for i in 0...input.length
  line = input[i]
  for j in 0...line.length
    char = line[j]
    if char == '#'
      for size in 1...[input.length - i, line.length - j].min
        if i+size < input.length && j+size < line.length
          if input[i + size][j + size] == '#' && input[i + size][j] == '#' && input[i][j + size] == '#'
            squares += 1
          end
        end
      end
    end
  end
end

print squares