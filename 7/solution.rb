# frozen_string_literal: true
#
require 'matrix'

input = File.readlines(File.dirname(__FILE__) + '/test_input.txt', chomp: true)

shovel_line = input.find{|l| l.start_with? 'SHOVEL'}
shovel_between = shovel_line.split(' is between ')[1].split(' and ')
unknowns = shovel_between
knowns = {}

need_to_knows = []
while unknowns.any?
  for u in unknowns
    unknown_line = input.find{|l| l.start_with?(u + ' is')}
    instruction = unknown_line.split(' is ')[1]
    if instruction.start_with?('at ')
      knowns[u] = instruction.split('at ')[1]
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
  end
end

p knowns
p need_to_knows

