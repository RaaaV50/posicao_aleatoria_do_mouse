Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$rand = New-Object System.Random

while ($true) {
    $dx = $rand.Next(-100, 101)
    $dy = $rand.Next(-100, 101)

    $pos = [System.Windows.Forms.Cursor]::Position

    $newX = [Math]::Max(0, $pos.X + $dx)
    $newY = [Math]::Max(0, $pos.Y + $dy)

    [System.Windows.Forms.Cursor]::Position = New-Object System.Drawing.Point($newX, $newY)

    $sleepTime = 10
    Start-Sleep -Seconds $sleepTime
}
