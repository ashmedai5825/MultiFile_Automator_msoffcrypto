MultiFile_Automator_msoffcrypto is a tool that automates the removal of the password from multiple files with the same password and the .xlsx extension, using the tool msoffcrypto-tool, which can be found in the following repository:

https://github.com/nolze/msoffcrypto-tool

Disclaimer: The msoffcrypto-tool is not my creation. This repository only provides a tool that helps when you need to remove the same password present in several .xlsx files.

How to use?

Enter the path to the folder containing the files:

# Path to the folder with the original files
CARPETA_ORIGEN="/home/user/example/"

Enter the password:

# Password you will use to decrypt
CLAVE="ex4mpl3"

Keep in mind that the files will be saved in the same folder where they are located.
