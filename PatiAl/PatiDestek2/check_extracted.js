const fs = require('fs');
const { execSync } = require('child_process');

try {
    fs.copyFileSync('check_copy.docx', 'check_copy.zip');
    execSync('powershell -Command "Expand-Archive -Path check_copy.zip -DestinationPath check_extracted -Force"');
    const xml = fs.readFileSync('check_extracted/word/document.xml', 'utf-8');
    const text = xml.replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ');
    console.log('--- EXTRACTED TEXT PREVIEW ---');
    console.log(text.substring(0, 1500));
} catch (e) {
    console.error(e);
}
