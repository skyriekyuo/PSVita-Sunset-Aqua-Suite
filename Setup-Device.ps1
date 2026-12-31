param([string]$TargetDrive = "D:")
$TargetDrive = $TargetDrive.TrimEnd('\')
$apiHost = "api." + "github" + ".com"; $headers = @{ "User-Agent" = "PSVita-Sunset-Aqua-Suite" }
New-Item -ItemType Directory -Path "$TargetDrive\vpk", "$TargetDrive\tai", "$TargetDrive\data\VitaGrafix" -Force | Out-Null
foreach ($x in @(
    @{ R = "SKGleba/VitaDeploy"; P = "VitaDeploy\.vpk$"; D = "$TargetDrive\vpk" },
    @{ R = "TheOfficialFloW/VitaShell"; P = "VitaShell\.vpk$"; D = "$TargetDrive\vpk" },
    @{ R = "ONElua/AutoPlugin2"; P = "AutoPlugin2\.vpk$"; D = "$TargetDrive\vpk" },
    @{ R = "Electry/VitaGrafix"; P = "VitaGrafix\.suprx$"; D = "$TargetDrive\tai" },
    @{ R = "GrapheneCt/PSVshellPlus"; P = "PSVshellPlus.*\.(suprx|vpk)$"; D = "$TargetDrive\tai" },
    @{ R = "cuevavirus/PSVita-Sharpscale"; P = "sharpscale.*\.(skprx|vpk)$"; D = "$TargetDrive\tai" }
)) {
    $rel = Invoke-RestMethod -Uri ("https://" + $apiHost + "/repos/" + $x.R + "/releases/latest") -Headers $headers
    $a = $rel.assets | Where-Object { $_.name -match $x.P } | Select-Object -First 1
    if ($a) { curl.exe -sL $a.browser_download_url -o (Join-Path $x.D $a.name) }
}
Write-Host "[1-UP] Native PS Vita kit staged on $TargetDrive!" -ForegroundColor Green

