#!/bin/bash

wget -O scoreboard.zip https://github.com/rollerderby/scoreboard/releases/download/v2025.6/crg-scoreboard_v2025.6.zip

UNZIP_DIR="$(pwd)/scoreboard"

unzip scoreboard.zip -d $UNZIP_DIR

cd $UNZIP_DIR

SCOREBOARD_DIRECTORY=$(ls -d */)

echo $(pwd)/$SCOREBOARD_DIRECTORY

mv $(pwd)/$SCOREBOARD_DIRECTORY/* $(pwd)

rm -d $(pwd)/$SCOREBOARD_DIRECTORY

sudo apt install openjdk-17-jdk -y

SCOREBOARD_START_SCRIPT="launch_scoreboard.sh"

if [ -e $SCOREBOARD_START_SCRIPT ] ; then
    rm $SCOREBOARD_START_SCRIPT
    echo "Removed Existing Start Script"
  else
    echo "Fresh Install"
fi

START_SCOREBOARD_COMMAND="$(pwd)/scoreboard.sh &"
CHROMIUM_COMMAND="chromium-browser --kiosk http://localhost:8000/views/standard?theme=null"

echo '#!/bin/bash' >> $SCOREBOARD_START_SCRIPT
echo $START_SCOREBOARD_COMMAND >> $SCOREBOARD_START_SCRIPT
echo "sleep 45" >> $SCOREBOARD_START_SCRIPT
echo $CHROMIUM_COMMAND >> $SCOREBOARD_START_SCRIPT

chmod +x $SCOREBOARD_START_SCRIPT

if ! [ -d ~/.config/autostart ]; then
  mkdir ~/.config/autostart
fi

SCOREBOARD_DESKTOP_FILE=(~/.config/autostart/scoreboard.desktop)

if [ -e $SCOREBOARD_DESKTOP_FILE ] ; then
    rm ~/.config/autostart/scoreboard.desktop
    echo "Removed Existing Autostart File"
  else
    echo "Fresh Install"
fi


echo "[Desktop Entry]" >> $SCOREBOARD_DESKTOP_FILE
echo "Type=Application" >> $SCOREBOARD_DESKTOP_FILE
echo "Exec=$(pwd)/$SCOREBOARD_START_SCRIPT" >> $SCOREBOARD_DESKTOP_FILE