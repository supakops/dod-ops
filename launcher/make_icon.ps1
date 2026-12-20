# Draws the icon of the project (our own drawing): half a star, half a cross, brass edges.
# dodops.ico for the launcher and the game, dodops_icon.tga for the window of the game.
Add-Type -AssemblyName System.Drawing
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
function Color($hex) { [Drawing.ColorTranslator]::FromHtml("#$hex") }
function Pt([double]$x, [double]$y) { New-Object Drawing.PointF $x, $y }
function Shade($top, $bottom) { New-Object Drawing.Drawing2D.LinearGradientBrush (New-Object Drawing.RectangleF 0, -1, 256, 258), (Color $top), (Color $bottom), 90 }
$brass = Color 'd0a24c'

$star = New-Object Drawing.Drawing2D.GraphicsPath
$pts = for ($i = 0; $i -lt 10; $i++) {
	$a = -[Math]::PI / 2 + $i * [Math]::PI / 5
	$r = 115; if ($i % 2) { $r = 44 }
	Pt (128 + $r * [Math]::Cos($a)) (138 + $r * [Math]::Sin($a))
}
$star.AddPolygon([Drawing.PointF[]]$pts)

$cross = New-Object Drawing.Drawing2D.GraphicsPath
for ($k = 0; $k -lt 4; $k++) {
	$arm = New-Object Drawing.Drawing2D.GraphicsPath
	$arm.AddBezier((Pt 112 112), (Pt 111 72), (Pt 100 42), (Pt 82 24))
	$arm.AddLine((Pt 82 24), (Pt 174 24))
	$arm.AddBezier((Pt 174 24), (Pt 156 42), (Pt 145 72), (Pt 144 112))
	$m = New-Object Drawing.Drawing2D.Matrix
	$m.RotateAt(90 * $k, (Pt 128 128))
	$arm.Transform($m)
	$cross.AddPath($arm, $true)
}
$cross.CloseFigure()

# every size is drawn on its own (4 times larger, then reduced), so the edges stay visible in the small ones
function Icon($n) {
	$big = New-Object Drawing.Bitmap (4 * $n), (4 * $n)
	$g = [Drawing.Graphics]::FromImage($big)
	$g.SmoothingMode = 'AntiAlias'; $g.PixelOffsetMode = 'HighQuality'
	$g.ScaleTransform(4 * $n / 256, 4 * $n / 256)
	$px = 256 / $n
	$line = [Math]::Max(4, $px); if ($n -le 24) { $line = 0.7 * $px }
	$frame = [Math]::Max(9, $px)
	$split = [Math]::Max(4, 0.8 * $px)
	$halves = @(
		@{ x = 0; back = (Shade '1f4a2a' '0d2a16'); path = $star; fill = (Shade 'f4efe2' 'd9d0ba') },
		@{ x = 128; back = (Shade 'a81c1c' '6a0f10'); path = $cross; fill = (Shade '24211c' '0e0c0a') })
	foreach ($h in $halves) {
		$rect = New-Object Drawing.RectangleF $h.x, 0, 128, 256
		$g.SetClip($rect)
		$g.FillRectangle($h.back, $rect)
		$pen = New-Object Drawing.Pen $brass, (2 * $line); $pen.MiterLimit = 6
		$g.DrawPath($pen, $h.path)
		$g.FillPath($h.fill, $h.path)
	}
	$g.ResetClip()
	$g.FillRectangle((New-Object Drawing.SolidBrush $brass), (128 - $split / 2), 0, $split, 256)
	$g.DrawRectangle((New-Object Drawing.Pen $brass, $frame), ($frame / 2), ($frame / 2), (256 - $frame), (256 - $frame))
	$g.Dispose()

	$b = New-Object Drawing.Bitmap $n, $n
	$q = [Drawing.Graphics]::FromImage($b)
	$q.InterpolationMode = 'HighQualityBicubic'; $q.PixelOffsetMode = 'HighQuality'
	$at = New-Object Drawing.Imaging.ImageAttributes; $at.SetWrapMode('TileFlipXY')
	$q.DrawImage($big, (New-Object Drawing.Rectangle 0, 0, $n, $n), 0, 0, $big.Width, $big.Height, 'Pixel', $at)
	$q.Dispose(); $big.Dispose()
	return $b
}

$sizes = 16, 20, 24, 32, 40, 48, 64, 128, 256
$png = foreach ($n in $sizes) { $m = New-Object IO.MemoryStream; (Icon $n).Save($m, [Drawing.Imaging.ImageFormat]::Png); , $m.ToArray() }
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

$n = 64; $b = Icon $n
$tga = New-Object byte[] (18 + $n * $n * 4)
$tga[2] = 2; $tga[12] = $n; $tga[14] = $n; $tga[16] = 32; $tga[17] = 8
for ($y = 0; $y -lt $n; $y++) { for ($x = 0; $x -lt $n; $x++) {
	$c = $b.GetPixel($x, $n - 1 - $y); $k = 18 + ($y * $n + $x) * 4
	$tga[$k] = $c.B; $tga[$k + 1] = $c.G; $tga[$k + 2] = $c.R; $tga[$k + 3] = $c.A
} }
[IO.File]::WriteAllBytes("$here\dodops_icon.tga", $tga)
(Icon 256).Save("$env:TEMP\dodops_icon_preview.png")
