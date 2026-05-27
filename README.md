# 📝 Todo Manager — `todo.sh`

A simple interactive Bash script for managing a to-do list directly from your terminal. Tasks are persisted in `~/todo.txt` and the menu loops until you choose to exit.

---

## 🚀 How to Run

```bash
chmod +x todo.sh
./todo.sh
```

---

## 📸 Screenshots

### 1. Main Menu

![Main Menu](screenshots/screenshot1.svg)

When the script launches, it displays a numbered menu with four options. The loop keeps this menu appearing after every action until the user selects **Exit (4)**.

---

### 2. Adding a New Task (Option 2)

![Adding Tasks](screenshots/screenshot2.svg)

Choosing option **2** prompts the user to type a task. The input is appended to `~/todo.txt` using `echo "$task" >> "$TODO_FILE"`. A confirmation message is shown after each addition. You can go back to the menu and add more tasks one by one.

---

### 3. Viewing All Tasks (Option 1)

![View Tasks](screenshots/screenshot3.svg)

Option **1** displays every line in `~/todo.txt` with line numbers using `nl -ba`. If the file is empty, a friendly "all caught up" message is shown instead. The numbers are key — they're used later for deletion.

---

### 4. Deleting a Task (Option 3)

![Delete Task](screenshots/screenshot4.svg)

Option **3** lists all tasks (numbered), then asks which number to remove. The script validates the input and uses `sed -i "${num}d"` to delete that exact line from the file. The remaining tasks are automatically renumbered on the next view. Here, task #2 ("Finish project report") is deleted, leaving tasks 1 and 2 renumbered cleanly.

---

### 5. Exiting the Program (Option 4)

![Exit](screenshots/screenshot5.svg)

Option **4** breaks the `while true` loop by calling `exit 0`, printing a farewell message and returning the user to their shell prompt cleanly.

---

## 🗂 File Structure

```
todo.sh          ← The main script
~/todo.txt       ← Auto-created task storage file (one task per line)
```

## 🔧 Key Bash Concepts Used

| Concept | Usage |
|---|---|
| `read` | Captures user menu choices and task text |
| `nl -ba` | Displays `todo.txt` with numbered lines |
| `echo >> file` | Appends a new task to the file |
| `sed -i "${num}d"` | Deletes a specific line by number |
| `while true` / `case` | Keeps the menu looping until exit |
| `wc -l` | Counts lines to validate deletion input |
