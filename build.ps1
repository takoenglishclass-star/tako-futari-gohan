# Rebuild index.html from the source file.
#
#   powershell -ExecutionPolicy Bypass -File build.ps1 -Source <path-to-source.html>
#
# The source is the artifact-format file: it has NO doctype/html/head/body wrapper,
# and its first line is the <title> tag. This script adds the wrapper and the
# metadata that only the web version needs (favicon, manifest, theme-color...).
#
# NOTE: this file is intentionally ASCII-only. Windows PowerShell 5.1 reads .ps1
# files as ANSI unless they carry a UTF-8 BOM, so non-ASCII text here would break.
param([Parameter(Mandatory=$true)][string]$Source)

$site  = $PSScriptRoot
$lines = Get-Content -Path $Source -Encoding UTF8
$title = $lines[0]
$body  = ($lines[1..($lines.Length-1)]) -join "`n"

$head = @'
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="color-scheme" content="light dark">
<meta name="description" content="&#20919;&#34101;&#24235;&#12395;&#12354;&#12427;&#12418;&#12398;&#12392;&#36913;&#20104;&#31639;&#12363;&#12425;&#12289;&#26376;&#26332;&#12399;&#12376;&#12414;&#12426;&#12398;&#19968;&#36913;&#38291;&#12398;&#29486;&#31435;&#12392;&#36023;&#12356;&#29289;&#12522;&#12473;&#12488;&#12434;&#12388;&#12367;&#12426;&#12414;&#12377;&#12290;">
<meta name="theme-color" content="#FAF6F2" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#201E21" media="(prefers-color-scheme: dark)">
<meta name="application-name" content="Tako Dish">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Tako Dish">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<link rel="icon" href="icons/icon.svg" type="image/svg+xml">
<link rel="icon" href="icons/icon-192.png" sizes="192x192" type="image/png">
<link rel="apple-touch-icon" href="icons/apple-touch-icon.png">
<link rel="manifest" href="manifest.webmanifest">
TITLE_HERE
</head>
<body>
'@
$head = $head.Replace("TITLE_HERE", $title)

$out = $head + "`n" + $body + "`n</body>`n</html>`n"
$path = Join-Path $site "index.html"
[System.IO.File]::WriteAllText($path, $out, (New-Object System.Text.UTF8Encoding($false)))
"wrote index.html ({0} bytes)" -f (Get-Item $path).Length
