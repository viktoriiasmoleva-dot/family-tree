# Генерирует иконки для PWA: градиент + дерево + красное сердце
Add-Type -AssemblyName System.Drawing

function New-Icon {
    param([int]$size, [string]$path)

    $bmp = New-Object System.Drawing.Bitmap($size, $size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'
    $s = $size / 512.0

    # фон: спокойный зелёный градиент
    $rect = New-Object System.Drawing.Rectangle(0, 0, $size, $size)
    $bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect, `
        [System.Drawing.Color]::FromArgb(255, 126, 200, 170), `
        [System.Drawing.Color]::FromArgb(255, 46, 110, 92), 90)
    $g.FillRectangle($bg, $rect)

    # ствол
    $trunk = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 122, 82, 52))
    $g.FillRectangle($trunk, [float](236*$s), [float](290*$s), [float](40*$s), [float](150*$s))

    # крона: три круга
    $leaf = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 62, 125, 100))
    $leaf2 = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 82, 152, 118))
    $g.FillEllipse($leaf,  [float](146*$s), [float](165*$s), [float](220*$s), [float](220*$s))
    $g.FillEllipse($leaf2, [float](100*$s), [float](230*$s), [float](170*$s), [float](170*$s))
    $g.FillEllipse($leaf2, [float](242*$s), [float](230*$s), [float](170*$s), [float](170*$s))
    $g.FillEllipse($leaf,  [float](186*$s), [float](120*$s), [float](140*$s), [float](140*$s))

    # красное сердце на кроне
    $red = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 226, 74, 74))
    $cy = 215
    $g.FillEllipse($red, [float](($cy-22)*$s), [float](185*$s), [float](26*$s), [float](26*$s))
    $g.FillEllipse($red, [float]($cy*$s),     [float](185*$s), [float](26*$s), [float](26*$s))
    $pts = @(
        (New-Object System.Drawing.PointF([float](($cy-9)*$s), [float](207*$s))),
        (New-Object System.Drawing.PointF([float](($cy+21)*$s), [float](207*$s))),
        (New-Object System.Drawing.PointF([float](($cy+6)*$s), [float](228*$s)))
    )
    $g.FillPolygon($red, $pts)

    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose()
    Write-Host "OK $path"
}

$dir = Split-Path $MyInvocation.MyCommand.Path
New-Icon 512 (Join-Path $dir 'icon-512.png')
New-Icon 192 (Join-Path $dir 'icon-192.png')
New-Icon 180 (Join-Path $dir 'apple-touch-icon.png')
