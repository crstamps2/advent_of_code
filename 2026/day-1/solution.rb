h = Hash.new(0)

File.foreach('input.txt') do |line|
  h[line.chomp] += 1
end

sorted = h.sort_by {|k,v| v}

puts sorted[0..2].to_h.keys.map(&:to_i).inject(:*)
puts sorted.reverse[0..2].to_h.keys.map(&:to_i).inject(:*)

