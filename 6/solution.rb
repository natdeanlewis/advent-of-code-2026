# frozen_string_literal: true
#
require 'matrix'

input = File.readlines(File.dirname(__FILE__) + '/input.txt', chomp: true)

dict = {}


for line in input
  root, connected = line.split('-')
  connected = connected.split(',')
  if dict.key?(root)
    for connection in connected
      dict[root] = dict[root].append(connection) unless dict[root].include?(connection)
    end
  else
    dict[root] = connected
  end
  
  for connection in connected
    if dict.key?(connection)
      dict[connection] = dict[connection].append(root) unless dict[connection].include?(root)
    else
      dict[connection] = [root]
    end
  end
end

# p dict

# corners are keys in dict w 2 vals, edges are those w 3, middle are those w 4

corners = []
edges = []
middles = []

dict.each do |k, v|
  if v.length == 2
    corners.append(k)
  elsif v.length == 3
    edges.append(k)
  else
    middles.append(k)
  end
end

# grid = [[corners.pop]]
size = Math.sqrt(dict.length)

grid = Array.new(size) { Array.new(size,"0")}
def print_grid(grid)
  grid.each do |l|
    p l
  end
end

#first row
grid[0][0] = corners.pop

def next_edge(node, edges, dict)
  edges.find{|e| dict[e].include?(node)}
end

for i in 0...size-2
  next_edge = next_edge(grid[0][i], edges, dict)
  grid[0][i+1] = next_edge
  edges.delete(next_edge)
end

top_right = corners.find{|c| dict[c].include?(grid[0][-2])}
grid[0][-1] = top_right
corners.delete(top_right)


#later rows
for row in 1...size
  for col in 0...size
    if col == 0 || col == size - 1
      if row == size - 1
        next_corner = corners.find{|c| dict[c].include?(grid[row - 1][col])}
        grid[row][col] = next_corner
        corners.delete(next_corner)
      else
        next_edge = edges.find{|c| dict[c].include?(grid[row - 1][col])}
        grid[row][col] = next_edge
        edges.delete(next_edge)
      end
    else
      if row == size - 1
        next_edge = edges.find{|c| dict[c].include?(grid[row - 1][col])}
        grid[row][col] = next_edge
        edges.delete(next_edge)
      else
        next_middle = middles.find{|c| dict[c].include?(grid[row - 1][col])}
        grid[row][col] = next_middle
        middles.delete(next_middle)
      end
    end
  end
end

# print_grid(grid)

puts 'Part 1: ',  grid[size / 2][size / 2]


coords_1, coords_2, coords_3, coords_7, coords_2026 = []
grid.each_with_index do |r, r_i|
  c_i = r.index("1")
  coords_1 = [r_i, c_i] if c_i
end

grid.each_with_index do |r, r_i|
  c_i = r.index("2")
  coords_2 = [r_i, c_i] if c_i
end

grid.each_with_index do |r, r_i|
  c_i = r.index("3")
  coords_3 = [r_i, c_i] if c_i
end

# grid.each_with_index do |r, r_i|
#   c_i = r.index("7")
#   coords_7 = [r_i, c_i] if c_i
# end

grid.each_with_index do |r, r_i|
  c_i = r.index("2026")
  coords_2026 = [r_i, c_i] if c_i
end

start = Matrix[[coords_1[0],coords_2[0],coords_3[0]], [coords_1[1],coords_2[1],coords_3[1]], [1,1,1]]
finish = Matrix[[47, 29, 56], [30, 59, 35], [1,1,1]]

# result = finish * start.inverse * Matrix[[coords_7[0]],[coords_7[1]],[1]]
result = finish * start.inverse * Matrix[[coords_2026[0]],[coords_2026[1]],[1]]

puts 'Part 2: ', result.element(0,0).to_i.to_s + ',' + result.element(1,0).to_i.to_s

