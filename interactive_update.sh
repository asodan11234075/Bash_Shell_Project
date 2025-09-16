#!/bin/bash

# Infinite loop to run every 1 minute
while true; do
    clear

    echo "🔁 System Update Check - $(date)"
    echo ""
    echo "📢 Why should you update your system regularly?"
    echo "- Security patches keep your system safe."
    echo "- New features improve usability."
    echo "- Performance optimizations make your system faster."
    echo "- Bug fixes solve known problems."
    echo ""
    
    # Ask for user's age
    read -p "Please enter your age: " age

    # Confirm the information
    while true; do
        echo ""
        echo "You entered age: $age"
        read -p "Is this correct? (yes/no): " confirm

        case $confirm in
            [Yy]* )
                break
                ;;
            [Nn]* )
                read -p "Please re-enter your age: " age
                ;;
            * )
                echo "Please answer yes or no."
                ;;
        esac
    done

    echo ""
    echo "👍 Thanks! Now checking for updates..."

    # Perform update and upgrade
    sudo apt update && sudo apt upgrade -y

    echo ""
    echo "✅ System update and upgrade completed at $(date)."
    echo "⏳ Waiting 1 minute before the next check..."
    echo ""

    # Wait for 1 minute before repeating
    sleep 60
done
