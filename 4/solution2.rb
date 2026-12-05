# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)

input = input.join('')

total = 0
colours = %w[r o y g b v]

def bfssolve(barcode, instructions, colours)
  queue = []
  visited = []

  #increase this
  for len in 1..barcode.length
    chunks = []
    for j in 0...(barcode.length / len)
      chunks.append(barcode[j*len, len])
    end
    p chunks
    pattern = ''
    invalid_length = false
    for k in 0...chunks[0].length  
      potential = ''
      chunks.each do |chunk|
        if chunk[k] != '?'
          if potential != '' && potential != chunk[k]
            p potential
            pp ['invalid length ', len]
            invalid_length = true
          else
            potential = chunk[k]
          end
        end
      end
      if invalid_length
        break
      end

      if potential == ''
        pattern += '?'
      else
        pattern += potential
      end
    end
    if !invalid_length
      p 'valid!'
      break
    end
  end
  p pattern
  return pattern.length
end


p ['barcode:', input]
instructions = ''
total += bfssolve(input, instructions, colours)
puts total
