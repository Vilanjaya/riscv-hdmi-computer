# Runs every program on the real board and checks what it sends and shows.
# Run tools/test_programs.py first.
param([string]$Port = 'COM29')

. "$PSScriptRoot\board.ps1"
$build = Join-Path $PSScriptRoot '..\build'
$tests = Get-Content "$build\board_tests.json" -Raw | ConvertFrom-Json
$failed = 0
$serial = Open-Board $Port

# Asks for the checksum of the picture. Text that arrives first is kept.
function Get-Picture {
    $serial.Write([byte[]](0xA5, 0x5A, 0xC3, 0x3D), 0, 4)
    $serial.ReadTimeout = 2000
    while (($byte = $serial.ReadByte()) -ne 0x16) { $script:text += [char]$byte }
    $value = [uint32]0
    for ($i = 0; $i -lt 4; $i++) { $value += [uint32]$serial.ReadByte() * [uint32][Math]::Pow(256, $i) }
    $value
}

function Report([string]$Name, [string]$Problem) {
    if ($Problem) { $script:failed++; Write-Output "FAIL  $Name  $Problem" } else { Write-Output "pass  $Name" }
}

try {
    foreach ($test in $tests) {
        $problem = ''
        $script:text = ''
        if (-not (Send-Program $serial "$build\$($test.file)")) { Report $test.name 'it did not load'; continue }
        foreach ($step in $test.steps) {
            foreach ($key in $step.keys.ToCharArray()) {
                $serial.Write("$key")
                Start-Sleep -Milliseconds $step.gap
            }
            $timer = [Diagnostics.Stopwatch]::StartNew()
            while ($timer.ElapsedMilliseconds -lt $step.wait) {
                $script:text += $serial.ReadExisting()
                # No need to wait longer once the last text has arrived
                if ($step.wait -gt 4000 -and $step.text -and $script:text -ceq $step.text) { break }
                Start-Sleep -Milliseconds 5
            }
            $script:text += $serial.ReadExisting()
            if ($null -ne $step.text -and $script:text -cne $step.text) {
                $problem += "sent '$($script:text)', not '$($step.text)'. "
            }
            if ($step.pictures.Count) {
                Start-Sleep -Milliseconds 40           # at least two whole frames
                $good = 0
                for ($i = 0; $i -lt $step.samples; $i++) {
                    $picture = Get-Picture
                    if ($step.pictures -contains $picture) { $good++ }
                    if ($step.samples -gt 1) { Start-Sleep -Milliseconds 170 }
                }
                # A moving picture may be caught halfway through a change once
                if ($good -lt [Math]::Max(1, $step.samples - 1)) { $problem += "$good of $($step.samples) pictures were right. " }
            }
        }
        Report $test.name $problem
    }

    # Damaged and unfinished programs must be refused
    $bytes = [IO.File]::ReadAllBytes("$build\01_hello.load")
    $bytes[60] = $bytes[60] -bxor 1
    [IO.File]::WriteAllBytes("$build\damaged.load", $bytes)
    [IO.File]::WriteAllBytes("$build\unfinished.load", $bytes[0..200])
    foreach ($name in 'damaged', 'unfinished') {
        Report "$name program refused" $(if (Send-Program $serial "$build\$name.load") { 'it was accepted' })
    }
    Report 'loads again afterwards' $(if (-not (Send-Program $serial "$build\01_hello.load")) { 'it did not load' })
} finally {
    $serial.Close()
}
Write-Output $(if ($failed) { "$failed FAILED" } else { 'Everything passed on the board' })
exit [int]($failed -gt 0)
