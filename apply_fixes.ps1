# Script to apply level generation fixes safely

$gameFile = "game.js"
$content = Get-Content $gameFile -Raw

# Fix 1: Hill Parallax (0.5 to 1.0)
$content = $content -replace 'translate\(-cameraX \* 0\.5, 0\);(\s+)this\.hills\.forEach', 'translate(-cameraX, 0); // Fixed to 1.0$1this.hills.forEach'
$content = $content -replace 'if \(h\.x \+ h\.w > cameraX \* 0\.5 && h\.x < cameraX \* 0\.5 \+ canvas\.width\)', 'if (h.x + h.w > cameraX && h.x < cameraX + canvas.width)'
$content = $content -replace 'Parallax Layer 2: Hills \(Moves at 50% speed\)', 'Parallax Layer 2: Hills (Moves at 100% speed - Fixed to ground)'

# Fix 2: Stepping Blocks (improve threshold and remove randomness)
$oldBlock = 'if \(h > 120 && Math\.random\(\) < 0\.7\) \{(\s+)const numBlocks = h > 180 \? 2 : 1;(\s+)const blockSpacing = 60;'
$newBlock = 'if (h > 100) { // Lower threshold$1const numBlocks = h > 160 ? 2 : 1;$2'

$content = $content -replace $oldBlock, $newBlock

# Save
Set-Content -Path $gameFile -Value $content -NoNewline

Write-Host "Fixes applied successfully!"
