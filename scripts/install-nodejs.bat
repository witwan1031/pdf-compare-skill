@echo off

echo Installing Node.js dependencies for PDF comparison tool...
echo ================================================

npm install pdf-parse commander chalk

echo ================================================
echo Installation completed successfully!
echo To use the tool, run: node index.js <file1.pdf> <file2.pdf>
pause
