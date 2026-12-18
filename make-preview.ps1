Add-Type -AssemblyName System.Drawing

$canvas = [System.Drawing.Bitmap]::new(1600, 1000)
$graphics = [System.Drawing.Graphics]::FromImage($canvas)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

function Brush([string]$hex) { [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml($hex)) }
function Font([string]$name, [float]$size, [System.Drawing.FontStyle]$style = [System.Drawing.FontStyle]::Regular) { [System.Drawing.Font]::new($name, $size, $style, [System.Drawing.GraphicsUnit]::Pixel) }
function Draw-CoverImage($path, $x, $y, $width, $height) {
  $photo = [System.Drawing.Image]::FromFile((Join-Path $PSScriptRoot $path))
  try {
    $ratio = [Math]::Max($width / $photo.Width, $height / $photo.Height)
    $sourceWidth = $width / $ratio
    $sourceHeight = $height / $ratio
    $source = [System.Drawing.RectangleF]::new(($photo.Width - $sourceWidth) / 2, ($photo.Height - $sourceHeight) / 2, $sourceWidth, $sourceHeight)
    $destination = [System.Drawing.RectangleF]::new($x, $y, $width, $height)
    $graphics.DrawImage($photo, $destination, $source, [System.Drawing.GraphicsUnit]::Pixel)
  } finally { $photo.Dispose() }
}

try {
  $cream = Brush '#f2eee5'; $ink = Brush '#28241e'; $olive = Brush '#778467'; $dark = Brush '#282e25'; $pale = Brush '#d9dfc8'; $white = Brush '#f8f5ed'
  $graphics.FillRectangle($cream, 0, 0, 1600, 1000)
  $graphics.FillRectangle($dark, 0, 0, 1600, 33)
  $graphics.DrawString('GOOD COFFEE. NO BIG OCCASION REQUIRED.', (Font 'Arial' 11 Bold), $white, 645, 9)
  $graphics.DrawString('BREW & CO.', (Font 'Arial' 31 Bold), $ink, 93, 73)
  $graphics.DrawString('OUR STORY       MENU       VISIT', (Font 'Arial' 16), $ink, 665, 83)
  $graphics.DrawString('EXPLORE THE MENU  ↗', (Font 'Arial' 15 Bold), $ink, 1285, 83)
  $graphics.DrawString('✳  YOUR DAILY PAUSE STARTS HERE', (Font 'Arial' 14 Bold), $olive, 95, 188)
  $graphics.DrawString('Coffee for', (Font 'Georgia' 98), $ink, 86, 246)
  $graphics.DrawString('the moments', (Font 'Georgia' 98), $ink, 86, 342)
  $graphics.DrawString('in between.', (Font 'Georgia' 98 Italic), $olive, 86, 438)
  $graphics.DrawString('Slow mornings. Quick catch-ups. A good cup, just because.', (Font 'Arial' 18), $ink, 94, 585)
  $graphics.DrawString('Pull up a chair and stay a while.', (Font 'Arial' 18), $ink, 94, 613)
  $buttonShape = [System.Drawing.Point[]]@(
    [System.Drawing.Point]::new(94, 673), [System.Drawing.Point]::new(334, 673),
    [System.Drawing.Point]::new(354, 693), [System.Drawing.Point]::new(354, 736),
    [System.Drawing.Point]::new(94, 736)
  )
  $graphics.FillPolygon($dark, $buttonShape)
  $graphics.DrawString("SEE WHAT'S BREWING  ↗", (Font 'Arial' 15 Bold), $white, 111, 695)
  Draw-CoverImage 'assets/latte.jpg' 866 162 637 622
  $graphics.FillEllipse($pale, 814, 648, 135, 135)
  $graphics.DrawString('GOOD DAYS', (Font 'Arial' 14 Bold), $ink, 837, 681)
  $graphics.DrawString('START HERE', (Font 'Arial' 14 Bold), $ink, 837, 703)
  $graphics.DrawString('✳', (Font 'Georgia' 31), $ink, 869, 724)
  $graphics.FillRectangle($pale, 0, 835, 1600, 73)
  $graphics.DrawString('FRESHLY MADE     ✳     SLOWLY ENJOYED     ✳     ALWAYS YOURS     ✳     FRESHLY MADE', (Font 'Georgia' 30), $dark, 80, 853)
  $graphics.DrawString('BREW & CO.  /  RESPONSIVE COFFEE SHOP WEBSITE CONCEPT', (Font 'Arial' 18 Bold), $ink, 92, 946)
  $graphics.DrawString('HTML  ·  CSS  ·  JAVASCRIPT', (Font 'Arial' 16), $ink, 1238, 948)
  $canvas.Save((Join-Path $PSScriptRoot 'upwork-preview.png'), [System.Drawing.Imaging.ImageFormat]::Png)
} finally {
  $graphics.Dispose()
  $canvas.Dispose()
}

