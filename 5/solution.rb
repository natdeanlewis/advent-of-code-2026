# frozen_string_literal: true
#
input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)[0]

buttons_input = input.split(' ')

buttons = []

buttons_input.each do |b|
  button = b[1,b.length - 2]
  buttons.append(button)
end

def operate(button, display)
  if button.length == 1
    return (display + button).to_i.to_s
  elsif button[0] == '*'
    return (display.to_i * button[1, button.length - 1].to_i).to_s
  elsif button[0] == '/'
    return (display.to_i / button[1, button.length - 1].to_i).to_s
  elsif button == 'oct'
    return display.to_i.to_s(8)
  elsif button == 'bksp'
    return '0' if display.length == 1
    return display[0, display.length - 1]
  else
    return display.gsub(button[0], button[-1])
  end
end

reachable = ['0']

# queue = []

# for button in buttons
#   queue.append([button])
# end

# for button1 in buttons
#   for button2 in buttons
#     queue.append([button1, button2])
#   end
# end

# for button1 in buttons
#   for button2 in buttons
#     for button3 in buttons
#       queue.append([button1, button2, button3])
#     end
#   end
# end

continue = true
while continue
  continue = false
  reachable_copy = []

  for state in reachable
    reachable_copy.append(state)
  end

  for state in reachable_copy
    for button in buttons
      display = state
      display = operate(button, display)

      if !reachable.include?(display) && display.length <= 4
        reachable.append(display)
        continue = true
      end
    end
  end

  p reachable.length
end


# for list in queue
#   display = '0'

#   for b in list
#     display = operate(b, display)

#   end

#   if !reachable.include?(display)
#     reachable.append(display)
#   end
# end

reachable_ordered_ints = reachable.map{|r| r.to_i}.sort

total = 0

for val in reachable_ordered_ints
  total += val
end

p reachable_ordered_ints
p total

