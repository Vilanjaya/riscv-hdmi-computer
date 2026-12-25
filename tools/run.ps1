# Assembles a program and runs it on the board, without rebuilding the FPGA.
#
#   tools\run.ps1 programs\01_hello.s
#   tools\run.ps1 programs\11_snake.s -Play          sends your key presses to it
#   tools\run.ps1 prebuilt\programs\01_hello.load    needs no Python
param([Parameter(Mandatory)][string]$Program, [string]$Port = 'COM29', [switch]$Play)

. "$PSScriptRoot\board.ps1"
$file = Join-Path ([System.IO.Path]::GetTempPath()) 'riscv_program.load'
if ($Program -like '*.load') {
    $file = $Program
} else {
    python "$PSScriptRoot\asm.py" $Program $file
    if ($LASTEXITCODE) { exit 1 }
}

$serial = Open-Board $Port
try {
    if (-not (Send-Program $serial $file)) { Write-Output 'It did not arrive correctly, please try again'; exit 1 }
    Write-Output 'Running on the board'
    if ($Play) {
        Write-Output 'Your keys now go to the board. Press Esc to stop.'
        $arrows = @{ UpArrow = 'w'; LeftArrow = 'a'; DownArrow = 's'; RightArrow = 'd' }
        while ($true) {
            $key = [Console]::ReadKey($true)
            if ($key.Key -eq 'Escape') { break }
            $letter = $arrows["$($key.Key)"]
            if (-not $letter) { $letter = "$($key.KeyChar)" }
            if ($letter -and $letter -ne "`0") { $serial.Write($letter) }
            $serial.DiscardInBuffer()
        }
    }
} finally {
    $serial.Close()
}
