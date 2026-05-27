#!/bin/bash

TODO_FILE="$HOME/todo.txt"

# Creates the file if it doesn't exist
touch "$TODO_FILE"

while true; do
    echo ""
    echo "============================="
    echo "        TO-DO MANAGER      "
    echo "============================="
    echo "1. View all tasks"
    echo "2. Add a new task"
    echo "3. Delete a task"
    echo "4. Exit"
    echo "============================="
    read -p "Choose an option (1-4): " choice

    case $choice in
        1)
            echo ""
            echo "----- Your Tasks -----"
            if [ ! -s "$TODO_FILE" ]; then
                echo "No tasks found. You're all caught up!"
            else
                nl -ba "$TODO_FILE"
            fi
            ;;
        2)
            echo ""
            read -p "Enter new task: " task
            if [ -z "$task" ]; then
                echo "Task cannot be empty!"
            else
                echo "$task" >> "$TODO_FILE"
                echo " Task added: $task"
            fi
            ;;
        3)
            echo ""
            if [ ! -s "$TODO_FILE" ]; then
                echo "No tasks to delete."
            else
                echo "----- Your Tasks -----"
                nl -ba "$TODO_FILE"
                echo ""
                read -p "Enter task number to delete: " num
                total=$(wc -l < "$TODO_FILE")
                if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le "$total" ]; then
                    task_text=$(sed -n "${num}p" "$TODO_FILE")
                    sed -i "${num}d" "$TODO_FILE"
                    echo "  Deleted task $num: $task_text"
                else
                    echo "Invalid task number."
                fi
            fi
            ;;
        4)
            echo ""
            echo " Goodbye! Stay productive!"
            echo ""
            exit 0
            ;;
        *)
            echo "Invalid option. Please choose 1-4."
            ;;
    esac
done
