# 高醫組織學全學期 665 片｜一鍵抓圖＋瘦身壓縮腳本 (修正版 v2)
$ErrorActionPreference = "Stop"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  高醫組織學全學期 665 片 - 一鍵抓圖與瘦身壓縮腳本 (v2)" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. 決定輸出位置 (images 資料夾)
$scriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$outDir = Join-Path $scriptDir "images"
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }

# 2. 自動尋找 Anki 的 collection.media 資料夾
$mediaDir = $null
$searchRoots = @()
if ($env:APPDATA) { $searchRoots += (Join-Path $env:APPDATA "Anki2") }
if ($env:LOCALAPPDATA) { $searchRoots += (Join-Path $env:LOCALAPPDATA "Anki2") }

foreach ($root in $searchRoots) {
    if (Test-Path $root) {
        $dirs = Get-ChildItem -Path $root -Directory -ErrorAction SilentlyContinue
        foreach ($d in $dirs) {
            $m = Join-Path $d.FullName "collection.media"
            if (Test-Path $m) {
                if ((Test-Path (Join-Path $m "bone1.png")) -or (Test-Path (Join-Path $m "GI1.png")) -or (Test-Path (Join-Path $m "epithelium1.png")) -or (Test-Path (Join-Path $m "skin1.png"))) {
                    $mediaDir = $m
                    break
                }
            }
        }
    }
    if ($mediaDir) { break }
}

if (-not $mediaDir) {
    Write-Host "[!] 找不到預設位置的 Anki collection.media" -ForegroundColor Yellow
    $mediaDir = Read-Host "請貼上你的 Anki collection.media 完整資料夾路徑 (例如 C:\Users\你的名字\AppData\Roaming\Anki2\使用者1\collection.media)"
    $mediaDir = $mediaDir.Trim('"').Trim()
}

if (-not (Test-Path $mediaDir)) {
    Write-Host "[X] 路徑不存在：$mediaDir" -ForegroundColor Red
    exit 1
}
Write-Host "[OK] 已鎖定 Anki 圖片資料夾：$mediaDir" -ForegroundColor Green
Write-Host "[OK] 輸出資料夾：$outDir" -ForegroundColor Green

# 3. 載入 JPEG 壓縮元件 (長邊上限 1400px, 品質 84)
$hasDrawing = $false
try {
    Add-Type -AssemblyName System.Drawing
    $jpgCodec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq "image/jpeg" } | Select-Object -First 1
    $encParams = New-Object System.Drawing.Imaging.EncoderParameters(1)
    $encParams.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter([System.Drawing.Imaging.Encoder]::Quality, [long]84)
    if ($jpgCodec) { $hasDrawing = $true }
} catch {
    Write-Host "[!] 無法載入 System.Drawing，將直接複製原檔 PNG (網頁會自動讀取)。" -ForegroundColor Yellow
    $hasDrawing = $false
}

function Convert-ToCrispJpg([string]$srcPath, [string]$dstPath) {
    $img = [System.Drawing.Image]::FromFile($srcPath)
    try {
        $maxSide = 1400
        $w = $img.Width
        $h = $img.Height
        if ($w -gt $maxSide -or $h -gt $maxSide) {
            if ($w -ge $h) {
                $newW = $maxSide
                $newH = [int]([Math]::Round($h * ($maxSide / [double]$w)))
            } else {
                $newH = $maxSide
                $newW = [int]([Math]::Round($w * ($maxSide / [double]$h)))
            }
        } else {
            $newW = $w
            $newH = $h
        }
        $bmp = New-Object System.Drawing.Bitmap($newW, $newH)
        try {
            $g = [System.Drawing.Graphics]::FromImage($bmp)
            $g.Clear([System.Drawing.Color]::White)
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
            $g.DrawImage($img, 0, 0, $newW, $newH)
            $g.Dispose()
            $bmp.Save($dstPath, $jpgCodec, $encParams)
        } finally {
            $bmp.Dispose()
        }
    } finally {
        $img.Dispose()
    }
}

$newPairs = @(
  "epithelium1.png|epi_01.jpg",
  "epithelium2.png|epi_02.jpg",
  "epithelium3.png|epi_03.jpg",
  "epithelium4.png|epi_04.jpg",
  "epithelium5.png|epi_05.jpg",
  "epithelium6.png|epi_06.jpg",
  "epithelium7.png|epi_07.jpg",
  "epithelium8.png|epi_08.jpg",
  "epithelium9.png|epi_09.jpg",
  "epithelium10.png|epi_10.jpg",
  "epithelium11.png|epi_11.jpg",
  "epithelium12.png|epi_12.jpg",
  "epithelium13.png|epi_13.jpg",
  "epithelium14.png|epi_14.jpg",
  "epithelium15.png|epi_15.jpg",
  "epithelium16.png|epi_16.jpg",
  "epithelium17.png|epi_17.jpg",
  "cnt1.png|cnt_01.jpg",
  "cnt2.png|cnt_02.jpg",
  "cnt3.png|cnt_03.jpg",
  "cnt4.png|cnt_04.jpg",
  "cnt5.png|cnt_05.jpg",
  "cnt6.png|cnt_06.jpg",
  "cnt7.png|cnt_07.jpg",
  "cnt8.png|cnt_08.jpg",
  "cnt9.png|cnt_09.jpg",
  "cnt10.png|cnt_10.jpg",
  "cnt11.png|cnt_11.jpg",
  "cnt12.png|cnt_12.jpg",
  "cnt13.png|cnt_13.jpg",
  "cnt14.png|cnt_14.jpg",
  "cnt15.png|cnt_15.jpg",
  "cnt16.png|cnt_16.jpg",
  "cnt17.png|cnt_17.jpg",
  "cnt18.png|cnt_18.jpg",
  "cnt19.png|cnt_19.jpg",
  "cnt20.png|cnt_20.jpg",
  "muscle1.png|mus_01.jpg",
  "muscle2.png|mus_02.jpg",
  "muscle3.png|mus_03.jpg",
  "muscle4.png|mus_04.jpg",
  "muscle5.png|mus_05.jpg",
  "muscle6.png|mus_06.jpg",
  "muscle7.png|mus_07.jpg",
  "muscle8.png|mus_08.jpg",
  "muscle9.png|mus_09.jpg",
  "muscle10.png|mus_10.jpg",
  "muscle11.png|mus_11.jpg",
  "muscle12.png|mus_12.jpg",
  "muscle13.png|mus_13.jpg",
  "muscle14.png|mus_14.jpg",
  "muscle15.png|mus_15.jpg",
  "muscle16.png|mus_16.jpg",
  "muscle17.png|mus_17.jpg",
  "bone1.png|bone_01.jpg",
  "bone2.png|bone_02.jpg",
  "bone3.png|bone_03.jpg",
  "bone4.png|bone_04.jpg",
  "bone5.png|bone_05.jpg",
  "bone6.png|bone_06.jpg",
  "bone7.png|bone_07.jpg",
  "bone8.png|bone_08.jpg",
  "bone9.png|bone_09.jpg",
  "bone10.png|bone_10.jpg",
  "bone11.png|bone_11.jpg",
  "bone12.png|bone_12.jpg",
  "bone13.png|bone_13.jpg",
  "bone14.png|bone_14.jpg",
  "bone15.png|bone_15.jpg",
  "bone16.png|bone_16.jpg",
  "bone17.png|bone_17.jpg",
  "bone18.png|bone_18.jpg",
  "bone19.png|bone_19.jpg",
  "bone20.png|bone_20.jpg",
  "bone21.png|bone_21.jpg",
  "bone22.png|bone_22.jpg",
  "bone23.png|bone_23.jpg",
  "bone24.png|bone_24.jpg",
  "bone25.png|bone_25.jpg",
  "bone26.png|bone_26.jpg",
  "bone27.png|bone_27.jpg",
  "bone28.png|bone_28.jpg",
  "bone29.png|bone_29.jpg",
  "bone30.png|bone_30.jpg",
  "bone31.png|bone_31.jpg",
  "bone32.png|bone_32.jpg",
  "bone33.png|bone_33.jpg",
  "oral1.png|oral_01.jpg",
  "oral2.png|oral_02.jpg",
  "oral3.png|oral_03.jpg",
  "oral4.png|oral_04.jpg",
  "oral5.png|oral_05.jpg",
  "oral6.png|oral_06.jpg",
  "oral7.png|oral_07.jpg",
  "oral8.png|oral_08.jpg",
  "oral9.png|oral_09.jpg",
  "oral10.png|oral_10.jpg",
  "oral11.png|oral_11.jpg",
  "oral12.png|oral_12.jpg",
  "oral13.png|oral_13.jpg",
  "oral14.png|oral_14.jpg",
  "oral15.png|oral_15.jpg",
  "oral16.png|oral_16.jpg",
  "oral17.png|oral_17.jpg",
  "oral18.png|oral_18.jpg",
  "oral19.png|oral_19.jpg",
  "oral20.png|oral_20.jpg",
  "oral21.png|oral_21.jpg",
  "oral22.png|oral_22.jpg",
  "oral23.png|oral_23.jpg",
  "oral24.png|oral_24.jpg",
  "oral25.png|oral_25.jpg",
  "oral26.png|oral_26.jpg",
  "oral27.png|oral_27.jpg",
  "oral28.png|oral_28.jpg",
  "oral29.png|oral_29.jpg",
  "oral30.png|oral_30.jpg",
  "oral31.png|oral_31.jpg",
  "oral32.png|oral_32.jpg",
  "oral33.png|oral_33.jpg",
  "oral34.png|oral_34.jpg",
  "oral35.png|oral_35.jpg",
  "oral36.png|oral_36.jpg",
  "oral37.png|oral_37.jpg",
  "oral38.png|oral_38.jpg",
  "oral39.png|oral_39.jpg",
  "oral40.png|oral_40.jpg",
  "oral41.png|oral_41.jpg",
  "oral42.png|oral_42.jpg",
  "oral43.png|oral_43.jpg",
  "oral44.png|oral_44.jpg",
  "oral45.png|oral_45.jpg",
  "oral46.png|oral_46.jpg",
  "oral47.png|oral_47.jpg",
  "oral48.png|oral_48.jpg",
  "oral49.png|oral_49.jpg",
  "oral50.png|oral_50.jpg",
  "oral51.png|oral_51.jpg",
  "oral52.png|oral_52.jpg",
  "oral53.png|oral_53.jpg",
  "oral54.png|oral_54.jpg",
  "oral55.png|oral_55.jpg",
  "oral56.png|oral_56.jpg",
  "oral57.png|oral_57.jpg",
  "oral58.png|oral_58.jpg",
  "GI1.png|gi_01.jpg",
  "GI2.png|gi_02.jpg",
  "GI3.png|gi_03.jpg",
  "GI4.png|gi_04.jpg",
  "GI5.png|gi_05.jpg",
  "GI6.png|gi_06.jpg",
  "GI7.png|gi_07.jpg",
  "GI8.png|gi_08.jpg",
  "GI9.png|gi_09.jpg",
  "GI10.png|gi_10.jpg",
  "GI11.png|gi_11.jpg",
  "GI12.png|gi_12.jpg",
  "GI13.png|gi_13.jpg",
  "GI14.png|gi_14.jpg",
  "GI15.png|gi_15.jpg",
  "GI16.png|gi_16.jpg",
  "GI17.png|gi_17.jpg",
  "GI18.png|gi_18.jpg",
  "GI19.png|gi_19.jpg",
  "GI20.png|gi_20.jpg",
  "GI21.png|gi_21.jpg",
  "GI22.png|gi_22.jpg",
  "GI23.png|gi_23.jpg",
  "GI24.png|gi_24.jpg",
  "GI25.png|gi_25.jpg",
  "GI26.png|gi_26.jpg",
  "GI27.png|gi_27.jpg",
  "GI28.png|gi_28.jpg",
  "GI29.png|gi_29.jpg",
  "GI30.png|gi_30.jpg",
  "GI31.png|gi_31.jpg",
  "GI32.png|gi_32.jpg",
  "GI33.png|gi_33.jpg",
  "GI34.png|gi_34.jpg",
  "GI35.png|gi_35.jpg",
  "GI36.png|gi_36.jpg",
  "GI37.png|gi_37.jpg",
  "GI38.png|gi_38.jpg",
  "GI39.png|gi_39.jpg",
  "GI40.png|gi_40.jpg",
  "GI41.png|gi_41.jpg",
  "GI42.png|gi_42.jpg",
  "GI43.png|gi_43.jpg",
  "GI44.png|gi_44.jpg",
  "GI45.png|gi_45.jpg",
  "GI46.png|gi_46.jpg",
  "GI47.png|gi_47.jpg",
  "GI48.png|gi_48.jpg",
  "GI49.png|gi_49.jpg",
  "GI50.png|gi_50.jpg",
  "GI51.png|gi_51.jpg",
  "GI52.png|gi_52.jpg",
  "GI53.png|gi_53.jpg",
  "GI54.png|gi_54.jpg",
  "GI55.png|gi_55.jpg",
  "GI56.png|gi_56.jpg",
  "GI57.png|gi_57.jpg",
  "GI58.png|gi_58.jpg",
  "GI59.png|gi_59.jpg",
  "GI60.png|gi_60.jpg",
  "GI61.png|gi_61.jpg",
  "GI62.png|gi_62.jpg",
  "GI63.png|gi_63.jpg",
  "GI64.png|gi_64.jpg",
  "GI65.png|gi_65.jpg",
  "GI66.png|gi_66.jpg",
  "GI67.png|gi_67.jpg",
  "GI68.png|gi_68.jpg",
  "GI69.png|gi_69.jpg",
  "GI70.png|gi_70.jpg",
  "GI71.png|gi_71.jpg",
  "GI72.png|gi_72.jpg",
  "GI73.png|gi_73.jpg",
  "GI74.png|gi_74.jpg",
  "GI75.png|gi_75.jpg",
  "GI76.png|gi_76.jpg",
  "GI77.png|gi_77.jpg",
  "GI78.png|gi_78.jpg",
  "GI79.png|gi_79.jpg",
  "GI80.png|gi_80.jpg",
  "GI81.png|gi_81.jpg",
  "GI82.png|gi_82.jpg",
  "GI83.png|gi_83.jpg",
  "GI84.png|gi_84.jpg",
  "LGP1.png|lgp_01.jpg",
  "LGP2.png|lgp_02.jpg",
  "LGP3.png|lgp_03.jpg",
  "LGP4.png|lgp_04.jpg",
  "LGP5.png|lgp_05.jpg",
  "LGP6.png|lgp_06.jpg",
  "LGP7.png|lgp_07.jpg",
  "LGP8.png|lgp_08.jpg",
  "LGP9.png|lgp_09.jpg",
  "LGP10.png|lgp_10.jpg",
  "LGP11.png|lgp_11.jpg",
  "LGP12.png|lgp_12.jpg",
  "LGP13.png|lgp_13.jpg",
  "LGP14.png|lgp_14.jpg",
  "LGP15.png|lgp_15.jpg",
  "LGP16.png|lgp_16.jpg",
  "LGP17.png|lgp_17.jpg",
  "LGP18.png|lgp_18.jpg",
  "LGP19.png|lgp_19.jpg",
  "LGP20.png|lgp_20.jpg",
  "LGP21.png|lgp_21.jpg",
  "LGP22.png|lgp_22.jpg",
  "LGP23.png|lgp_23.jpg",
  "LGP24.png|lgp_24.jpg",
  "LGP25.png|lgp_25.jpg",
  "LGP26.png|lgp_26.jpg",
  "LGP27.png|lgp_27.jpg",
  "LGP28.png|lgp_28.jpg",
  "LGP29.png|lgp_29.jpg",
  "LGP30.png|lgp_30.jpg",
  "LGP31.png|lgp_31.jpg",
  "LGP32.png|lgp_32.jpg",
  "LGP33.png|lgp_33.jpg",
  "LGP34.png|lgp_34.jpg",
  "LGP35.png|lgp_35.jpg",
  "LGP36.png|lgp_36.jpg",
  "LGP37.png|lgp_37.jpg",
  "LGP38.png|lgp_38.jpg",
  "LGP39.png|lgp_39.jpg",
  "LGP40.png|lgp_40.jpg",
  "LGP41.png|lgp_41.jpg",
  "CI1.png|ci_01.jpg",
  "CI2.png|ci_02.jpg",
  "CI3.png|ci_03.jpg",
  "CI4.png|ci_04.jpg",
  "CI5.png|ci_05.jpg",
  "CI6.png|ci_06.jpg",
  "CI7.png|ci_07.jpg",
  "CI8.png|ci_08.jpg",
  "CI9.png|ci_09.jpg",
  "CI10.png|ci_10.jpg",
  "CI11.png|ci_11.jpg",
  "CI12.png|ci_12.jpg",
  "CI13.png|ci_13.jpg",
  "CI14.png|ci_14.jpg",
  "CI15.png|ci_15.jpg",
  "CI16.png|ci_16.jpg",
  "CI17.png|ci_17.jpg",
  "CI18.png|ci_18.jpg",
  "CI19.png|ci_19.jpg",
  "CI20.png|ci_20.jpg",
  "CI21.png|ci_21.jpg",
  "CI22.png|ci_22.jpg",
  "CI23.png|ci_23.jpg",
  "CI24.png|ci_24.jpg",
  "CI25.png|ci_25.jpg",
  "CI26.png|ci_26.jpg",
  "CI27.png|ci_27.jpg",
  "CI28.png|ci_28.jpg",
  "CI29.png|ci_29.jpg",
  "CI30.png|ci_30.jpg",
  "CI31.png|ci_31.jpg",
  "CI32.png|ci_32.jpg",
  "CI33.png|ci_33.jpg",
  "CI34.png|ci_34.jpg",
  "CI35.png|ci_35.jpg",
  "CI36.png|ci_36.jpg",
  "CI37.png|ci_37.jpg",
  "CI38.png|ci_38.jpg",
  "CI39.png|ci_39.jpg",
  "CI40.png|ci_40.jpg",
  "CI41.png|ci_41.jpg",
  "CI42.png|ci_42.jpg",
  "CI43.png|ci_43.jpg",
  "CI44.png|ci_44.jpg",
  "CI45.png|ci_45.jpg",
  "CI46.png|ci_46.jpg",
  "CI47.png|ci_47.jpg",
  "CI48.png|ci_48.jpg",
  "CI49.png|ci_49.jpg",
  "CI50.png|ci_50.jpg",
  "CI51.png|ci_51.jpg",
  "CI52.png|ci_52.jpg",
  "CI53.png|ci_53.jpg",
  "CI54.png|ci_54.jpg",
  "CI55.png|ci_55.jpg",
  "CI56.png|ci_56.jpg",
  "CI57.png|ci_57.jpg",
  "CI58.png|ci_58.jpg",
  "CI59.png|ci_59.jpg",
  "CI60.png|ci_60.jpg",
  "CI61.png|ci_61.jpg",
  "CI62.png|ci_62.jpg",
  "CI63.png|ci_63.jpg",
  "CI64.png|ci_64.jpg",
  "CI65.png|ci_65.jpg",
  "CI66.png|ci_66.jpg",
  "CI67.png|ci_67.jpg",
  "CI68.png|ci_68.jpg",
  "CI69.png|ci_69.jpg",
  "CI70.png|ci_70.jpg",
  "CI71.png|ci_71.jpg",
  "CI72.png|ci_72.jpg",
  "CI73.png|ci_73.jpg",
  "CI74.png|ci_74.jpg",
  "CI75.png|ci_75.jpg",
  "CI76.png|ci_76.jpg",
  "CI77.png|ci_77.jpg",
  "CI78.png|ci_78.jpg",
  "CI79.png|ci_79.jpg",
  "CI80.png|ci_80.jpg",
  "CI81.png|ci_81.jpg",
  "CI82.png|ci_82.jpg",
  "CI83.png|ci_83.jpg",
  "CI84.png|ci_84.jpg",
  "CI85.png|ci_85.jpg",
  "nerve1.png|nerve_01.jpg",
  "nerve2.png|nerve_02.jpg",
  "nerve3.png|nerve_03.jpg",
  "nerve4.png|nerve_04.jpg",
  "nerve5.png|nerve_05.jpg",
  "nerve6.png|nerve_06.jpg",
  "nerve7.png|nerve_07.jpg",
  "nerve8.png|nerve_08.jpg",
  "nerve9.png|nerve_09.jpg",
  "nerve10.png|nerve_10.jpg",
  "nerve11.png|nerve_11.jpg",
  "nerve12.png|nerve_12.jpg",
  "nerve13.png|nerve_13.jpg",
  "nerve14.png|nerve_14.jpg",
  "nerve15.png|nerve_15.jpg",
  "nerve16.png|nerve_16.jpg",
  "nerve17.png|nerve_17.jpg",
  "nerve18.png|nerve_18.jpg",
  "nerve19.png|nerve_19.jpg",
  "nerve20.png|nerve_20.jpg",
  "nerve21.png|nerve_21.jpg",
  "nerve22.png|nerve_22.jpg",
  "nerve23.png|nerve_23.jpg",
  "nerve24.png|nerve_24.jpg",
  "nerve25.png|nerve_25.jpg",
  "nerve26.png|nerve_26.jpg",
  "nerve27.png|nerve_27.jpg",
  "nerve28.png|nerve_28.jpg",
  "nerve29.png|nerve_29.jpg",
  "nerve30.png|nerve_30.jpg",
  "nerve31.png|nerve_31.jpg",
  "nerve32.png|nerve_32.jpg",
  "nerve33.png|nerve_33.jpg",
  "nerve34.png|nerve_34.jpg",
  "nerve35.png|nerve_35.jpg",
  "nerve36.png|nerve_36.jpg",
  "nerve37.png|nerve_37.jpg",
  "nerve38.png|nerve_38.jpg",
  "nerve39.png|nerve_39.jpg",
  "nerve40.png|nerve_40.jpg",
  "nerve41.png|nerve_41.jpg",
  "nerve42.png|nerve_42.jpg",
  "nerve43.png|nerve_43.jpg",
  "nerve44.png|nerve_44.jpg",
  "nerve45.png|nerve_45.jpg",
  "nerve46.png|nerve_46.jpg",
  "nerve47.png|nerve_47.jpg"
)

Write-Host ""
Write-Host "開始處理一段＋二段共 $($newPairs.Count) 張新圖片..." -ForegroundColor Cyan
$okNew = 0
$fallbackPng = 0
$missNew = @()
$totalBytes = 0

foreach ($item in $newPairs) {
    $parts = $item.Split('|')
    $srcName = $parts[0]
    $dstName = $parts[1]
    $srcFile = Join-Path $mediaDir $srcName
    $dstFile = Join-Path $outDir $dstName
    if (Test-Path $srcFile) {
        if ($hasDrawing) {
            try {
                Convert-ToCrispJpg $srcFile $dstFile
                $okNew++
                $totalBytes += (Get-Item $dstFile).Length
            } catch {
                $pngFallback = [System.IO.Path]::ChangeExtension($dstFile, ".png")
                Copy-Item -Path $srcFile -Destination $pngFallback -Force
                $okNew++
                $fallbackPng++
                $totalBytes += (Get-Item $pngFallback).Length
            }
        } else {
            $pngFallback = [System.IO.Path]::ChangeExtension($dstFile, ".png")
            Copy-Item -Path $srcFile -Destination $pngFallback -Force
            $okNew++
            $fallbackPng++
            $totalBytes += (Get-Item $pngFallback).Length
        }
        if ($okNew % 50 -eq 0 -or $okNew -eq $newPairs.Count) {
            Write-Host "   進度：$okNew / $($newPairs.Count) ..." -ForegroundColor Gray
        }
    } else {
        $missNew += $srcName
    }
}

$mb = [Math]::Round($totalBytes / 1MB, 2)
Write-Host ""
Write-Host "[OK] 一段＋二段新圖處理完成！成功：$okNew / $($newPairs.Count) 張，總容量：$mb MB" -ForegroundColor Green
if ($fallbackPng -gt 0) {
    Write-Host "[!] 其中 $fallbackPng 張改以原檔 PNG 複製（網頁會自動辨識顯示）" -ForegroundColor Yellow
}
if ($missNew.Count -gt 0) {
    Write-Host "[!] 找不到以下 $($missNew.Count) 張原圖（前 10 張）：$($missNew[0..([Math]::Min(9, $missNew.Count - 1))] -join ', ')" -ForegroundColor Yellow
}

Write-Host ""
$ansE3 = Read-Host "你的 GitHub 原本已經有三段 263 張圖片嗎？按 Enter 直接跳過；如果要把三段 263 張也一起複製到這個 images 資料夾，請輸入 Y 再按 Enter"
if ($ansE3 -match "^[Yy]$") {
    $e3Pairs = @(
  "skin1.png|skin_01.png",
  "skin2.png|skin_02.png",
  "skin3.png|skin_03.png",
  "skin4.png|skin_04.png",
  "skin5.png|skin_05.png",
  "skin6.png|skin_06.png",
  "skin7.png|skin_07.png",
  "skin8.png|skin_08.png",
  "skin9.png|skin_09.png",
  "skin10.png|skin_10.png",
  "skin11.png|skin_11.png",
  "skin12.png|skin_12.png",
  "skin13.png|skin_13.png",
  "skin14.png|skin_14.png",
  "skin15.png|skin_15.png",
  "skin16.png|skin_16.png",
  "skin17.png|skin_17.png",
  "skin18.png|skin_18.png",
  "skin19.png|skin_19.png",
  "skin20.png|skin_20.png",
  "skin21.png|skin_21.png",
  "skin22.png|skin_22.png",
  "skin23.png|skin_23.png",
  "skin24.png|skin_24.png",
  "skin25.png|skin_25.png",
  "skin26.png|skin_26.png",
  "skin27.png|skin_27.png",
  "skin28.png|skin_28.png",
  "skin29.png|skin_29.png",
  "skin30.png|skin_30.png",
  "skin31.png|skin_31.png",
  "skin32.png|skin_32.png",
  "skin33.png|skin_33.png",
  "skin34.png|skin_34.png",
  "skin35.png|skin_35.png",
  "skin36.png|skin_36.png",
  "skin37.png|skin_37.png",
  "skin38.png|skin_38.png",
  "skin39.png|skin_39.png",
  "skin40.png|skin_40.png",
  "skin41.png|skin_41.png",
  "skin42.png|skin_42.png",
  "skin43.png|skin_43.png",
  "skin44.png|skin_44.png",
  "skin45.png|skin_45.png",
  "skin46.png|skin_46.png",
  "skin47.png|skin_47.png",
  "skin48.png|skin_48.png",
  "skin49.png|skin_49.png",
  "Respiratory1.png|resp_01.png",
  "Respiratory2.png|resp_02.png",
  "Respiratory3.png|resp_03.png",
  "Respiratory4.png|resp_04.png",
  "Respiratory5.png|resp_05.png",
  "Respiratory6.png|resp_06.png",
  "Respiratory7.png|resp_07.png",
  "Respiratory8.png|resp_08.png",
  "Respiratory9.png|resp_09.png",
  "Respiratory10.png|resp_10.png",
  "Respiratory11.png|resp_11.png",
  "Respiratory12.png|resp_12.png",
  "Respiratory13.png|resp_13.png",
  "Respiratory14.png|resp_14.png",
  "Respiratory15.png|resp_15.png",
  "Respiratory16.png|resp_16.png",
  "Respiratory17.png|resp_17.png",
  "Respiratory18.png|resp_18.png",
  "Respiratory19.png|resp_19.png",
  "Respiratory20.png|resp_20.png",
  "Respiratory21.png|resp_21.png",
  "Respiratory22.png|resp_22.png",
  "Respiratory23.png|resp_23.png",
  "Respiratory24.png|resp_24.png",
  "Respiratory25.png|resp_25.png",
  "Respiratory26.png|resp_26.png",
  "Respiratory27.png|resp_27.png",
  "Respiratory28.png|resp_28.png",
  "Respiratory29.png|resp_29.png",
  "Respiratory30.png|resp_30.png",
  "Respiratory31.png|resp_31.png",
  "Respiratory32.png|resp_32.png",
  "Respiratory33.png|resp_33.png",
  "Respiratory34.png|resp_34.png",
  "Respiratory35.png|resp_35.png",
  "Respiratory36.png|resp_36.png",
  "Respiratory37.png|resp_37.png",
  "Respiratory38.png|resp_38.png",
  "Respiratory39.png|resp_39.png",
  "Respiratory40.png|resp_40.png",
  "Respiratory41.png|resp_41.png",
  "Respiratory42.png|resp_42.png",
  "Respiratory43.png|resp_43.png",
  "Respiratory44.png|resp_44.png",
  "Respiratory45.png|resp_45.png",
  "Respiratory46.png|resp_46.png",
  "Respiratory47.png|resp_47.png",
  "Respiratory48.png|resp_48.png",
  "Respiratory49.png|resp_49.png",
  "Respiratory50.png|resp_50.png",
  "Respiratory51.png|resp_51.png",
  "Respiratory52.png|resp_52.png",
  "Male reproductive1.png|male_01.png",
  "Male reproductive2.png|male_02.png",
  "Male reproductive3.png|male_03.png",
  "Male reproductive4.png|male_04.png",
  "Male reproductive5.png|male_05.png",
  "Male reproductive6.png|male_06.png",
  "Male reproductive7.png|male_07.png",
  "Male reproductive8.png|male_08.png",
  "Male reproductive9.png|male_09.png",
  "Male reproductive10.png|male_10.png",
  "Male reproductive11.png|male_11.png",
  "Male reproductive12.png|male_12.png",
  "Male reproductive13.png|male_13.png",
  "Male reproductive14.png|male_14.png",
  "Male reproductive15.png|male_15.png",
  "Male reproductive16.png|male_16.png",
  "Male reproductive17.png|male_17.png",
  "Male reproductive18.png|male_18.png",
  "Male reproductive19.png|male_19.png",
  "Male reproductive20.png|male_20.png",
  "Male reproductive21.png|male_21.png",
  "Male reproductive22.png|male_22.png",
  "Male reproductive23.png|male_23.png",
  "Male reproductive24.png|male_24.png",
  "Male reproductive25.png|male_25.png",
  "Male reproductive26.png|male_26.png",
  "Male reproductive27.png|male_27.png",
  "Male reproductive28.png|male_28.png",
  "Male reproductive29.png|male_29.png",
  "Male reproductive30.png|male_30.png",
  "Male reproductive31.png|male_31.png",
  "Male reproductive32.png|male_32.png",
  "Male reproductive33.png|male_33.png",
  "Male reproductive34.png|male_34.png",
  "Male reproductive35.png|male_35.png",
  "Male reproductive36.png|male_36.png",
  "Male reproductive37.png|male_37.png",
  "Male reproductive38.png|male_38.png",
  "Male reproductive39.png|male_39.png",
  "Male reproductive40.png|male_40.png",
  "Male reproductive41.png|male_41.png",
  "Male reproductive42.png|male_42.png",
  "Male reproductive43.png|male_43.png",
  "Male reproductive44.png|male_44.png",
  "Male reproductive45.png|male_45.png",
  "Male reproductive46.png|male_46.png",
  "Male reproductive47.png|male_47.png",
  "Male reproductive48.png|male_48.png",
  "Male reproductive49.png|male_49.png",
  "Female Reproductive1.png|female_01.png",
  "Female Reproductive2.png|female_02.png",
  "Female Reproductive3.png|female_03.png",
  "Female Reproductive4.png|female_04.png",
  "Female Reproductive5.png|female_05.png",
  "Female Reproductive6.png|female_06.png",
  "Female Reproductive7.png|female_07.png",
  "Female Reproductive8.png|female_08.png",
  "Female Reproductive9.png|female_09.png",
  "Female Reproductive10.png|female_10.png",
  "Female Reproductive11.png|female_11.png",
  "Female Reproductive12.png|female_12.png",
  "Female Reproductive13.png|female_13.png",
  "Female Reproductive14.png|female_14.png",
  "Female Reproductive15.png|female_15.png",
  "Female Reproductive16.png|female_16.png",
  "Female Reproductive17.png|female_17.png",
  "Female Reproductive18.png|female_18.png",
  "Female Reproductive19.png|female_19.png",
  "Female Reproductive20.png|female_20.png",
  "Female Reproductive21.png|female_21.png",
  "Female Reproductive22.png|female_22.png",
  "Female Reproductive23.png|female_23.png",
  "Female Reproductive24.png|female_24.png",
  "Female Reproductive25.png|female_25.png",
  "Female Reproductive26.png|female_26.png",
  "Female Reproductive27.png|female_27.png",
  "Female Reproductive28.png|female_28.png",
  "Female Reproductive29.png|female_29.png",
  "Female Reproductive30.png|female_30.png",
  "Female Reproductive31.png|female_31.png",
  "Female Reproductive32.png|female_32.png",
  "Female Reproductive33.png|female_33.png",
  "Female Reproductive34.png|female_34.png",
  "Female Reproductive35.png|female_35.png",
  "Female Reproductive36.png|female_36.png",
  "Female Reproductive37.png|female_37.png",
  "Female Reproductive38.png|female_38.png",
  "Female Reproductive39.png|female_39.png",
  "Female Reproductive40.png|female_40.png",
  "Female Reproductive41.png|female_41.png",
  "Female Reproductive42.png|female_42.png",
  "Female Reproductive43.png|female_43.png",
  "Female Reproductive44.png|female_44.png",
  "Female Reproductive45.png|female_45.png",
  "Female Reproductive46.png|female_46.png",
  "Female Reproductive47.png|female_47.png",
  "Urinary1.png|urinary_01.png",
  "Urinary2.png|urinary_02.png",
  "Urinary3.png|urinary_03.png",
  "Urinary4.png|urinary_04.png",
  "Urinary5.png|urinary_05.png",
  "Urinary6.png|urinary_06.png",
  "Urinary7.png|urinary_07.png",
  "Urinary8.png|urinary_08.png",
  "Urinary9.png|urinary_09.png",
  "Urinary10.png|urinary_10.png",
  "Urinary11.png|urinary_11.png",
  "Urinary12.png|urinary_12.png",
  "Urinary13.png|urinary_13.png",
  "Urinary14.png|urinary_14.png",
  "Urinary15.png|urinary_15.png",
  "Urinary16.png|urinary_16.png",
  "Urinary17.png|urinary_17.png",
  "Urinary18.png|urinary_18.png",
  "Urinary19.png|urinary_19.png",
  "Urinary20.png|urinary_20.png",
  "Urinary21.png|urinary_21.png",
  "Urinary22.png|urinary_22.png",
  "Urinary23.png|urinary_23.png",
  "Urinary24.png|urinary_24.png",
  "Urinary25.png|urinary_25.png",
  "Urinary26.png|urinary_26.png",
  "Urinary27.png|urinary_27.png",
  "Urinary28.png|urinary_28.png",
  "Urinary29.png|urinary_29.png",
  "Urinary30.png|urinary_30.png",
  "Endocrine1.png|endo_01.png",
  "Endocrine2.png|endo_02.png",
  "Endocrine3.png|endo_03.png",
  "Endocrine4.png|endo_04.png",
  "Endocrine5.png|endo_05.png",
  "Endocrine6.png|endo_06.png",
  "Endocrine7.png|endo_07.png",
  "Endocrine8.png|endo_08.png",
  "Endocrine9.png|endo_09.png",
  "Endocrine10.png|endo_10.png",
  "Endocrine11.png|endo_11.png",
  "Endocrine12.png|endo_12.png",
  "Endocrine13.png|endo_13.png",
  "Endocrine14.png|endo_14.png",
  "Endocrine15.png|endo_15.png",
  "Endocrine16.png|endo_16.png",
  "Endocrine17.png|endo_17.png",
  "Endocrine18.png|endo_18.png",
  "Endocrine19.png|endo_19.png",
  "Endocrine20.png|endo_20.png",
  "Endocrine21.png|endo_21.png",
  "Endocrine22.png|endo_22.png",
  "Endocrine23.png|endo_23.png",
  "Endocrine24.png|endo_24.png",
  "Endocrine25.png|endo_25.png",
  "Endocrine26.png|endo_26.png",
  "Endocrine27.png|endo_27.png",
  "Endocrine28.png|endo_28.png",
  "Endocrine29.png|endo_29.png",
  "Endocrine30.png|endo_30.png",
  "Endocrine31.png|endo_31.png",
  "Endocrine32.png|endo_32.png",
  "Endocrine33.png|endo_33.png",
  "Endocrine34.png|endo_34.png",
  "Endocrine35.png|endo_35.png",
  "Endocrine36.png|endo_36.png"
    )
    $okE3 = 0
    foreach ($item in $e3Pairs) {
        $parts = $item.Split('|')
        $srcFile = Join-Path $mediaDir $parts[0]
        $dstFile = Join-Path $outDir $parts[1]
        if (Test-Path $srcFile) {
            if (-not (Test-Path $dstFile)) {
                Copy-Item -Path $srcFile -Destination $dstFile -Force
            }
            $okE3++
        }
    }
    Write-Host "[OK] 三段 263 張補齊完成（$okE3 / $($e3Pairs.Count) 張）！" -ForegroundColor Green
}

Write-Host ""
Write-Host "全部完成！請檢查資料夾內的 images 資料夾是否有圖片，再上傳至 GitHub。" -ForegroundColor Cyan
