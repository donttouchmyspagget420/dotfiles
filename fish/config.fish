function gparted
     sudo WAYLAND_DISPLAY=$WAYLAND_DISPLAY XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR gparted
end
function todo
    cd ~/Workplace/cpp/todo_cli && ls && ./todo
    cd - 
end
function weather
    cd ~/Workplace/python/weather_app/ & python tiempo.py disown;exit
    cd -
end
