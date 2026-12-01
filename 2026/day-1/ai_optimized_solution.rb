# Same output as solution.rb, but faster: read the whole file and split it in one go
# (no per-line chomp/String allocation), tally the raw strings, and only call to_i on
# the six winning ids. Note: sort_by isn't stable, so count ties may order differently.
counts = File.read('input.txt').split.tally.sort_by { |_, n| n }

puts counts.first(3).map { |id, _| id.to_i }.inject(:*)
puts counts.last(3).reverse.map { |id, _| id.to_i }.inject(:*)
