# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/test_input.txt', chomp: true)

input = input.join('')

total = 0
colours = %w[r o y g b v]

def bfssolve(barcode, instructions, colours)
  queue = []
  visited = []

  for colour in colours
    queue.append(colour)
  end

  i = 0
  while queue.any?
    if i > 100000000
      return false
    else
        # i += 1
    end
    instructions = queue.pop
    p instructions

    # p [instructions, queue]
    if can_print(instructions, barcode)
      p 'yes!'
      p instructions
      return instructions.length
    elsif can_print(instructions, barcode[0, instructions.length])
      if instructions.length < barcode.length
        for colour in colours
          if !visited.include?(instructions + colour)
            queue.append(instructions + colour)
            visited.append(instructions)
          end
        end
      end
    end
  end
end

def can_print(instructions, barcode)
  max_loops = barcode.length / instructions.length + 1
  looped_instructions = instructions * max_loops

  for i in 0...barcode.length
    if looped_instructions[i] != barcode[i] and barcode[i] != '?'
      return false
    end
  end

  true
end

p ['barcode:', input]
instructions = ''
total += bfssolve(input, instructions, colours)
puts total
