# Loads the test program, listens for a few seconds and compares every result
# with the software model. Usage: tools\board_test.ps1 -Port COM29
param([string]$Port = 'COM29', [int]$Seconds = 5)

$firmware = Join-Path $PSScriptRoot '..\firmware'
$expected = (Get-Content "$firmware\expected.txt" -Raw) -replace "`r", ''
$names    = Get-Content "$firmware\test_names.txt"

. "$PSScriptRoot\board.ps1"
$serial = Open-Board $Port
try {
    if (-not (Send-Program $serial "$firmware\tests.load")) { Write-Output 'FAIL: the program did not arrive'; exit 1 }
    Start-Sleep -Seconds $Seconds
    $text = $serial.ReadExisting()
} finally {
    $serial.Close()
}

# Keep only complete passes: drop the partial ones at each end
$first = $text.IndexOf("BEGIN`n")
$last  = $text.LastIndexOf("END`n")
if ($first -lt 0 -or $last -lt $first) {
    Write-Output "FAIL: no complete pass seen, $($text.Length) characters received"
    Write-Output $text.Substring(0, [Math]::Min(300, $text.Length))
    exit 1
}
$passes = $text.Substring($first, $last + 4 - $first) -split '(?<=END\n)' | Where-Object { $_ }
$bad = @($passes | Where-Object { $_ -cne $expected })
$badPlaces = @(0..(@($passes).Count - 1) | Where-Object { @($passes)[$_] -cne $expected } | ForEach-Object { $_ + 1 })

if ($bad.Count -eq 0) {
    Write-Output "PASS: $($names.Count) tests, $(@($passes).Count) complete passes, all match the model"
    exit 0
}
Write-Output "FAIL: $($bad.Count) of $(@($passes).Count) passes differ, numbers $($badPlaces -join ', '). First one:"
$want = $expected -split "`n"
$got  = $bad[0] -split "`n"
for ($i = 0; $i -lt $names.Count; $i++) {
    if ($got[$i + 1] -cne $want[$i + 1]) {
        Write-Output ("  {0,-14} got {1}  want {2}" -f $names[$i], $got[$i + 1], $want[$i + 1])
    }
}
exit 1
