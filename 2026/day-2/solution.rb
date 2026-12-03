program = File.read('input.txt').chomp.chars

waypoints = 'roygbv'.chars
priority = waypoints.zip([1,6,5,4,3,2]).to_h

program_sorted_by_weight = program.sort_by { |color| priority.fetch(color) }

def travel(waypoints, program)
  distance_traveled = 0
  current_index = 0

  waypoints.rotate(1).cycle do |current_waypoint|
    distance_traveled += 1
    current_index += 1 if program[current_index] == current_waypoint
    break if current_index == program.size
  end

  return distance_traveled
end

puts travel(waypoints, program)
puts travel(waypoints, program_sorted_by_weight)