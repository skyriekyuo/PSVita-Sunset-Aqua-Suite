$d=(Get-PSDrive -PSProvider FileSystem|?{Test-Path "$($_.Root)app"}|select -First 1).Name+":"
if($d -eq ":"){throw "PS Vita SD2Vita card (ux0:) not detected!"}
md "$d\vpk","$d\data","$d\pspemu\ISO","$d\pspemu\PSP\GAME","$d\tai","$d\picture" -Force|Out-Null
py "$PSScriptRoot\build_vita_assets.py" "$d\"
Write-Host "PS Vita SD2Vita ($d) Ready!" -ForegroundColor Green
