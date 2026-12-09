# frozen_string_literal: true
#
require 'matrix'

input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)

shovel_line = input.find{|l| l.start_with? 'SHOVEL'}
shovel_between = shovel_line.split(' is between ')[1].split(' and ')

barrel_line = input.find{|l| l.start_with? 'X'}


# unknowns = shovel_between

unknowns = [barrel_line.split(' from ')[1]]

knowns = {}
need_to_knows = []
while unknowns.any?
  for u in unknowns
    unknown_line = input.find{|l| l.start_with?(u + ' is ')}
    if unknown_line
      instruction = unknown_line.split(' is ')[1]
      if instruction.start_with?('at ')
        knowns[u] = instruction.split('at ')[1].split(',').map(&:to_i)
        unknowns.delete(u)
      elsif instruction.start_with?('between ')
        need_to_knows.append(unknown_line)
        unknowns += instruction.split('between ')[1].split(' and ')
        unknowns.delete(u)
      else
        need_to_knows.append(unknown_line)
        unknowns.append(instruction.split(' from ')[1])
        unknowns.delete(u)
      end
    else
      unknown_line = input.find{|l| l.include?(' from ' + u)}

      instruction = unknown_line.split(' from ')[0]
      p instruction, u, unknown_line
      flipped_line = u + ' is ' + unknown_line.split(' is ')[1].split(' from ')[0] + ' from ' + instruction.split(' is ')[0]
      p flipped_line
      # remember to invert direction!
      input.append(flipped_line)
      # need_to_knows.append(flipped_line)
      # unknowns.append(instruction.split(' is ')[0])
      # unknowns.delete(u)
      end
  end
end

# p knowns
# p need_to_knows

for i in 1..need_to_knows.length
  n = need_to_knows[-i]
  node, rest = n.split(' is ')
  if rest.start_with?('between ')
    between = rest.split('between ')[1].split(' and ')
    knowns[node] = [knowns[between[0]][0] + knowns[between[1]][0], knowns[between[0]][1] + knowns[between[1]][1]].map{|e| e/2.0}
  else
    vector, from_node = rest.split(' from ')
    vector_coords = vector.split(',').map(&:to_i)
    knowns[node] = [knowns[from_node][0] + vector_coords[0], knowns[from_node][1] + vector_coords[1]]
  end
end

p 'Shovel is at: '
shovel_between = shovel_line.split(' is between ')[1].split(' and ')
a = knowns[shovel_between[0]]
b = knowns[shovel_between[1]]
p [a[0] + b[0], a[1] + b[1]].map{|e| e/2.0}
