# By JATR, 2026.12.01
# https://adventofcode.com/2026/day/1

$puzzledata = Get-Content 2026day01.dat   # Load the data, it must be copied from https://adventofcode.com/2026/day/1/input and saved in a file called 2026day01.dat

$ThreeMostCommon = @( $puzzledata | Group-Object | Sort-Object -Property Count -Descending | Select-Object -First 3 )  # PowerShell has a nice cmdlet to group data with that it is easy to find the needed data
$ThreeLeastCommon = @( $puzzledata | Group-Object | Sort-Object -Property Count -Descending | Select-Object -Last 3 )

Write-host "Part 1 answer:" $([int]$ThreeMostCommon[0].name * [int]$ThreeMostCommon[1].name * [int]$ThreeMostCommon[2].name)
Write-host "Part 2 answer:" $([int]$ThreeLeastCommon[0].name * [int]$ThreeLeastCommon[1].name * [int]$ThreeLeastCommon[2].name)
