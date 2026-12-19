# Draws the icon of the project (our own drawing): dodops.ico for the launcher, dodops_icon.tga for the window of the game.
Add-Type -AssemblyName System.Drawing
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$big = New-Object Drawing.Bitmap 256, 256
$g = [Drawing.Graphics]::FromImage($big)
$g.SmoothingMode = 'AntiAlias'
function Brush($r, $gr, $b) { New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb($r, $gr, $b)) }
$brass = Brush 208 162 76
$light = Brush 226 184 98
$olive = Brush 90 94 56

$g.FillRectangle((Brush 23 20 15), 0, 0, 256, 256)
$g.DrawRectangle((New-Object Drawing.Pen $brass, 12), 6, 6, 243, 243)
# helmet: dome, rim, strap
$g.FillPie($olive, 44, 52, 168, 190, 180, 180)
$g.FillRectangle($brass, 30, 146, 196, 14)
$g.DrawArc((New-Object Drawing.Pen $brass, 9), 66, 92, 124, 126, 0, 180)
# star
$pts = @()
for ($i = 0; $i -lt 10; $i++) {
	$a = -[Math]::PI / 2 + $i * [Math]::PI / 5
	$r = 34; if ($i % 2) { $r = 14 }
	$pts += New-Object Drawing.PointF (128 + $r * [Math]::Cos($a)), (106 + $r * [Math]::Sin($a))
}
$g.FillPolygon($light, [Drawing.PointF[]]$pts)
$g.Dispose()

function Resized($n) {
	$b = New-Object Drawing.Bitmap $n, $n
	$q = [Drawing.Graphics]::FromImage($b)
	$q.InterpolationMode = 'HighQualityBicubic'; $q.PixelOffsetMode = 'HighQuality'
	$at = New-Object Drawing.Imaging.ImageAttributes; $at.SetWrapMode('TileFlipXY')
	$q.DrawImage($big, (New-Object Drawing.Rectangle 0, 0, $n, $n), 0, 0, 256, 256, 'Pixel', $at)
	$q.Dispose()
	return $b
}

$sizes = 16, 24, 32, 48, 64, 256
$png = foreach ($n in $sizes) { $m = New-Object IO.MemoryStream; (Resized $n).Save($m, [Drawing.Imaging.ImageFormat]::Png); , $m.ToArray() }
$o = New-Object IO.MemoryStream
$w = New-Object IO.BinaryWriter $o
$w.Write([uint16]0); $w.Write([uint16]1); $w.Write([uint16]$sizes.Count)
$off = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
	$d = [byte]($sizes[$i] % 256)
	$w.Write($d); $w.Write($d); $w.Write([uint16]0); $w.Write([uint16]1); $w.Write([uint16]32)
	$w.Write([uint32]$png[$i].Length); $w.Write([uint32]$off); $off += $png[$i].Length
}
foreach ($p in $png) { $w.Write([byte[]]$p) }
[IO.File]::WriteAllBytes("$here\dodops.ico", $o.ToArray())

$n = 64; $b = Resized $n
$tga = New-Object byte[] (18 + $n * $n * 4)
$tga[2] = 2; $tga[12] = $n; $tga[14] = $n; $tga[16] = 32; $tga[17] = 8
for ($y = 0; $y -lt $n; $y++) { for ($x = 0; $x -lt $n; $x++) {
	$c = $b.GetPixel($x, $n - 1 - $y); $k = 18 + ($y * $n + $x) * 4
	$tga[$k] = $c.B; $tga[$k + 1] = $c.G; $tga[$k + 2] = $c.R; $tga[$k + 3] = $c.A
} }
[IO.File]::WriteAllBytes("$here\dodops_icon.tga", $tga)
$big.Save("$env:TEMP\dodops_icon_preview.png")