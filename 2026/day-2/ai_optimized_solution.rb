# Same output as solution.rb, but instead of simulating every step around the track
# it adds up the distance between consecutive waypoints (about 6 steps per character).
program = File.read('input.txt').chomp
steps = program.tr('roygbv', "\0-\5").bytes # position on the track, r=0 .. v=5

# Steps from one waypoint to the next one are (to - from - 1) % 6 + 1,
# so 1..6 and staying put costs a full lap. Written inline to avoid a call per character.
position = 0
part1 = 0
steps.each do |step|
  part1 += (step - position - 1) % 6 + 1
  position = step
end
puts part1

# Part 2's order is fixed (r, then v, b, g, y, o), so each color is visited as one group:
# one trip to reach it, then a full lap per extra copy. Counting avoids sorting the program.
position = 0
part2 = 0
[0, 5, 4, 3, 2, 1].each do |step|
  count = program.count('roygbv'[step])
  next if count.zero?

  part2 += (step - position - 1) % 6 + 1 + 6 * (count - 1)
  position = step
end
puts part2
