# Tạo index.html (bản PWA cài được) từ app.html và vẽ icon PNG
$ErrorActionPreference = "Stop"
$dir = $PSScriptRoot
Set-Location $dir

$body = Get-Content -Raw -Encoding UTF8 (Join-Path $dir "app.html")
$head = @'
<!doctype html>
<html lang="vi">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#B3261E">
<meta name="description" content="Lịch âm dương, ngày tốt xấu, phong thủy, tử vi, gieo quẻ 1900–2200">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<meta name="apple-mobile-web-app-title" content="Lịch Vạn Niên">
<link rel="manifest" href="manifest.json">
<link rel="icon" type="image/png" href="icon-192.png">
<link rel="apple-touch-icon" href="apple-touch-icon.png">
<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>
'@
$html = $head + "`n" + $body + "`n</html>`n"
[System.IO.File]::WriteAllText((Join-Path $dir "index.html"), $html, (New-Object System.Text.UTF8Encoding($false)))

Add-Type -AssemblyName System.Drawing
function New-Icon([int]$size, [string]$file, [double]$pad) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = "AntiAlias"; $g.TextRenderingHint = "AntiAliasGridFit"
  $g.Clear([System.Drawing.Color]::FromArgb(179, 38, 30))
  $inner = $size * (1 - 2 * $pad); $o = $size * $pad
  # vầng trăng vàng
  $gold = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(240, 192, 80))
  $r = $inner * 0.20
  $g.FillEllipse($gold, [single]($o + $inner * 0.74), [single]($o + $inner * 0.00), [single]$r, [single]$r)
  $red = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(179, 38, 30))
  $g.FillEllipse($red, [single]($o + $inner * 0.80), [single]($o + $inner * -0.03), [single]$r, [single]$r)
  # chữ
  $cream = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 246, 232))
  $sf = New-Object System.Drawing.StringFormat; $sf.Alignment = "Center"; $sf.LineAlignment = "Center"
  $f1 = New-Object System.Drawing.Font ("Georgia", [single]($inner * 0.30), [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
  $g.DrawString("Lịch", $f1, $cream, (New-Object System.Drawing.RectangleF ([single]$o, [single]($o + $inner * 0.16), [single]$inner, [single]($inner * 0.5))), $sf)
  $f2 = New-Object System.Drawing.Font ("Segoe UI", [single]($inner * 0.13), [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
  $g.DrawString("VẠN NIÊN", $f2, $gold, (New-Object System.Drawing.RectangleF ([single]$o, [single]($o + $inner * 0.66), [single]$inner, [single]($inner * 0.2))), $sf)
  $g.Dispose(); $bmp.Save((Join-Path $dir $file), [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
}
New-Icon 192 "icon-192.png" 0.08
New-Icon 512 "icon-512.png" 0.08
New-Icon 512 "icon-maskable-512.png" 0.16
New-Icon 180 "apple-touch-icon.png" 0.08
Write-Output "Đã tạo index.html và icon."
