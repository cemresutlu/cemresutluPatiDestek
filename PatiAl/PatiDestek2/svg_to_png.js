const { spawnSync } = require('child_process');
const fs = require('fs');
const path = require('path');

const chromePath = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';

function renderSvgToPng(svgPath, pngPath, width = 800, height = 1000) {
    const htmlContent = `<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style>
* { margin:0; padding:0; box-sizing: border-box; }
body { background: white; width: ${width}px; height: ${height}px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
svg { width: 100%; height: 100%; }
</style>
</head>
<body>
${fs.readFileSync(svgPath, 'utf-8')}
</body>
</html>`;

    const tempHtml = path.resolve(__dirname, 'temp_render.html');
    fs.writeFileSync(tempHtml, htmlContent, 'utf-8');

    spawnSync(chromePath, [
        '--headless=new',
        '--disable-gpu',
        '--no-sandbox',
        `--window-size=${width},${height}`,
        `--screenshot=${pngPath}`,
        tempHtml
    ]);

    if (fs.existsSync(tempHtml)) fs.unlinkSync(tempHtml);
    return fs.existsSync(pngPath);
}

// Let's create a test SVG
const testSvg = path.resolve(__dirname, 'test.svg');
fs.writeFileSync(testSvg, `<svg viewBox="0 0 400 200" xmlns="http://www.w3.org/2000/svg">
<rect x="10" y="10" width="380" height="180" fill="white" stroke="black" stroke-width="2"/>
<text x="200" y="105" font-size="20" font-weight="bold" text-anchor="middle">TEST SVG TO PNG</text>
</svg>`, 'utf-8');

const testPng = path.resolve(__dirname, 'test.png');
const ok = renderSvgToPng(testSvg, testPng, 600, 300);
console.log('Render success:', ok);
if (ok) console.log('PNG size:', fs.statSync(testPng).size);
