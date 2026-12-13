const { spawnSync } = require('child_process');
const fs = require('fs');
const path = require('path');

const chromePath = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const htmlFile = path.resolve(__dirname, 'sinav_dokumani.html');
const pdfFile = path.resolve(__dirname, 'PatiDestek_Sinav_Dokumani.pdf');

console.log('HTML path:', htmlFile);
console.log('PDF path:', pdfFile);

const res = spawnSync(chromePath, [
    '--headless=new',
    '--disable-gpu',
    '--no-sandbox',
    '--no-pdf-header-footer',
    `--print-to-pdf=${pdfFile}`,
    htmlFile
], { encoding: 'utf-8' });

console.log('Stdout:', res.stdout);
console.log('Stderr:', res.stderr);
console.log('Exit code:', res.status);
console.log('PDF exists:', fs.existsSync(pdfFile));
if (fs.existsSync(pdfFile)) {
    console.log('PDF size:', fs.statSync(pdfFile).size);
}
