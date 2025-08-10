#!/bin/bash

SERVER_DIR="$HOME/Documents/minecraft_server"
JAR_FILE="server.jar"
JAVA_OPTS="-Xmx1024M -Xms1024M"
NGROK_CMD="ngrok tcp 25565"

function show_help() {
    echo "Minecraft Server Manager"
    echo "Usage: $0 {help|start|init}"
    echo ""
    echo "Commands:"
    echo "  help    Show this help message"
    echo "  start   Start the Minecraft server and ngrok tunnel"
    echo "  init    Create server directory and download server.jar"
}

function start_server() {
    if [ ! -f "$SERVER_DIR/$JAR_FILE" ]; then
        echo "Error: $JAR_FILE not found in $SERVER_DIR. Run '$0 init' first."
        exit 1
    fi

    osascript -e "tell application \"Terminal\" to do script \"cd '$SERVER_DIR' && java $JAVA_OPTS -jar $JAR_FILE nogui\""
    sleep 1
    osascript -e "tell application \"Terminal\" to do script \"$NGROK_CMD\""
    echo "Minecraft server and ngrok tunnel started."
}

function init_server() {
    mkdir -p "$SERVER_DIR"
    cd "$SERVER_DIR"
    if [ ! -f "$JAR_FILE" ]; then
        echo "Downloading Minecraft server jar..."
        curl -o "$JAR_FILE" "https://launcher.mojang.com/v1/objects/fe3aa5b2b8b6b6e2b8e6b8e6b8e6b8e6b8e6b8e6/server.jar"
        echo "Download complete."
    else
        echo "$JAR_FILE already exists."
    fi
    echo "Initialization complete. Please review and accept the EULA in $SERVER_DIR/eula.txt after first run."
}

case "$1" in
    help|"")
        show_help
        ;;
    start)
        start_server
        ;;
    init)
        init_server
        ;;
    *)
        echo "Unknown command: $1"
        show_help
        exit 1
        ;;
esac