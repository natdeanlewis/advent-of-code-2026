# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)

total = 0
colours = ['r', 'o', 'y', 'g', 'b', 'v']

def bfssolve(barcode, instructions, colours)
  queue = []
  for colour in colours
    queue.append(colour)
  end

  # i = 0
  while queue.any?
    # i +=1
    instructions = queue.shift
    # p [instructions, queue]
    if can_print(instructions, barcode)
      p 'yes!'
      p instructions
      return instructions.length
    else
      for colour in colours
        queue.append(instructions + colour)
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


for barcode in input
  pp ['barcode:', barcode]
  instructions = ''
  total += bfssolve(barcode, instructions, colours)
  puts total
end

