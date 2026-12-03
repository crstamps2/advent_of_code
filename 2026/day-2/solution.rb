program = File.read('input.txt').chomp.chars

waypoints = 'roygbv'.chars

distance_traveled = 0
current_index = 0

waypoints.rotate(1).cycle do |current_waypoint|
  distance_traveled += 1
  current_index += 1 if program[current_index] == current_waypoint
  break if current_index == program.size
end

puts distance_traveled