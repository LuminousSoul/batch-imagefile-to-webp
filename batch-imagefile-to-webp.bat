@echo off
set /p filetype=Enter the file extension to convert (e.g. jpg, png, jpeg): 

echo Converting all *.%filetype% files to WebP...

for %%f in (*.%filetype%) do (
    echo Converting "%%f"...
    cwebp -q 80 -m 6 -alpha_filter best -sharp_yuv "%%f" -o "%%~nf.webp"
)

echo Done!
pause
	