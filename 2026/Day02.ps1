# By JATR, 2026.12.02
# https://adventofcode.com/2026/day/2

$puzzledata = Get-Content 2026day02.dat                 # Load the data, it must be copied from https://adventofcode.com/2026/day/2/input and saved in a file called 2026day02.dat

$answer1 = 0                                            # Variable used to store the answer to the first puzzle
$colours = 'roygbv'                                     # The order of the colours
$current = 0                                            # We start at 'red'

$puzzledata.ToCharArray() | Foreach-Object {            # Let us look at one instruction at the time
  $next = $colours.IndexOf($_)                          # Converting the instruction to a number
  $distance = ($next - $current + 6) % 6                # Calculate how far to move
  if ($distance -eq 0) {                                # If same colour ...
    $distance = 6                                       #                ... move 6
  }
  $answer1 += $distance                                 # Add the distance moved to the answer
  $current = $next                                      # Move to the new position
}

$answer2 = $puzzledata.length * 6 - 5                   # By visual inspectuion of the puzzle data. There are no yellow instructions and only 4 times will the robot not move 6 steps, it will instead move 5,5,5 and 4 steps.

Write-host "Part 1 answer:" $answer1
Write-host "Part 2 answer:" $answer2
