h = Hash.new(0)

File.foreach('input.txt') do |line|
  h[line.chomp] += 1
end

h = h.sort_by {|k,v| v}.reverse[0..2].to_h

total = h.keys.map(&:to_i).inject(:*)

puts total