function gparted
     sudo WAYLAND_DISPLAY=$WAYLAND_DISPLAY XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR gparted
end
function lightdm-gtk-greeter-settings
	sudo WAYLAND_DISPLAY=$WAYLAND_DISPLAY XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR lightdm-gtk-greeter-settings
end
function todo
    cd ~/Workplace/cpp/todo_cli && ls && ./todo
    cd - 
end
function weather
    cd ~/Workplace/python/weather_app/ & python tiempo.py disown;exit
    cd -
end
function eww
    ~/eww/target/release/eww $argv
end
function xampp
  sudo /opt/lampp/xampp $argv
end

fish_add_path $HOME/.config/composer/vendor/bin



# Added by LM Studio CLI (lms)
set -gx PATH $PATH /home/dont/.lmstudio/bin
# End of LM Studio CLI section

