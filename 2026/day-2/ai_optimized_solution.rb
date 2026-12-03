# Same output as solution.rb, but faster: instead of walking the track one waypoint at a
# time (and re-sorting the program for part 2), do the arithmetic directly.
#
# The track is the 6-cycle r o y g b v. Going from waypoint p to waypoint t costs
# ((t - p - 1) % 6) + 1 steps (6 when staying on the same waypoint, i.e. a full lap),
# starting from 'r'. Part 2 only needs the letter counts: the longest route visits the
# colors in the fixed order r v b g y o, so each color's run costs 6 per repeat and the
# hop between runs costs 5 (the longest possible hop between different waypoints).
STEPS = 6

# Map letters to their position on the track (r=0 ... v=5).
program = File.read('input.txt').chomp.tr('roygbv', "\0\1\2\3\4\5")

# Part 1: total steps for the program as written.
previous = 0
total = program.size
program.each_byte do |position|
  total += (position - previous - 1) % STEPS
  previous = position
end
puts total

# Part 2: total steps for the best (longest) reordering, from letter counts only.
previous = 0
total = 0
[0, 5, 4, 3, 2, 1].each do |position|
  count = program.count(position.chr)
  next if count.zero?

  total += (position - previous - 1) % STEPS + 1 + (count - 1) * STEPS
  previous = position
end
puts total
