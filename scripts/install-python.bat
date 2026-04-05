@echo off

echo Installing Python dependencies for PDF comparison tool...
echo ================================================

pip install PyPDF2 termcolor

echo ================================================
echo Installation completed successfully!
echo To use the tool, run: python compare_pdfs.py <file1.pdf> <file2.pdf>
pause
