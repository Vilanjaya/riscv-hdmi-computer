# Shared by the other scripts: talks to the board over USB

function Open-Board([string]$Port) {
    $serial = [System.IO.Ports.SerialPort]::new($Port, 115200)
    $serial.ReadBufferSize = 1048576
    $serial.WriteBufferSize = 65536
    $serial.Encoding = [System.Text.Encoding]::Latin1
    $serial.WriteTimeout = 10000
    $serial.Open()
    # The USB chip can still hold old output. Let it arrive and throw it away.
    Start-Sleep -Milliseconds 500
    $serial.DiscardInBuffer()
    $serial
}

# Sends a .load file. Returns $true if the board says it arrived correctly.
function Send-Program($serial, [string]$File) {
    $bytes = [System.IO.File]::ReadAllBytes((Resolve-Path $File))
    $serial.Write($bytes, 0, $bytes.Length)
    $timer = [Diagnostics.Stopwatch]::StartNew()
    while ($timer.Elapsed.TotalSeconds -lt 8) {
        if ($serial.BytesToRead) {
            $answer = $serial.ReadByte()
            if ($answer -eq 0x06) { return $true }
            if ($answer -eq 0x15) { return $false }
        } else {
            Start-Sleep -Milliseconds 2
        }
    }
    throw 'The board did not answer'
}
