#!/bin/bash

# Target directory
TARGET_DIR="output_HTML"
DOXYFILE="Doxyfile_HTML"
DOXYFILE_PDF="Doxyfile_PDF"
DOXYFILE_CHM="Doxyfile_CHM"
HTML_DIR="output_HTML/html/index.html"
HTML_CHM="output_CHM/html"
LATEX_DIR="output_PDF/latex"
TARGET_DIR="output_HTML"

#Run Doxygen HTML
echo "Running HTML Doxygen..."
doxygen "$DOXYFILE" || { echo "❌ Doxygen HTML failed."; exit 1; }
#Run Doxygen CHM
#echo "Running CHM Doxygen..."
#doxygen "$DOXYFILE_CHM" || { echo "❌ Doxygen CHM failed."; exit 1; }
#Run Doxygen PDF
#echo "Running PDF Doxygen..."
#doxygen "$DOXYFILE" || { echo "❌ Doxygen PDF failed."; exit 1; }

# Create the redirect file
cat  <<EOF > "$TARGET_DIR/index.html"
<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="refresh" content="0; URL='html/index.html'" />
  </head>
  <body>
    <p>If you are not redirected automatically, <a href='html/index.html'>documentation</a>click here</p>
  </body>
</html>
EOF

#Just move PDF file

#Just move chp file 

echo "✅ Redirect index.html created in $TARGET_DIR"
