rows = File.readlines('input1.txt', chomp: true)

matrix = []
rows.each { |row| matrix.push(row.chars) } 

horizontal_dist = 0
vertical_dist = 0

matrix.each_with_index do |row, i|
  row.each_with_index do |node, j|
    next if node == '.'
    if node == '#'
      
    end
  end
end
