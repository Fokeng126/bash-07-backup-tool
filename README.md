# Bash-07-Backup-Tool

## Problem statement

- The goal was to create a Bash script that makes compressed backups of a folder.
- The script needed to accept options for choosing the backup destination and the number of backups to keep.
- Older backups needed to be deleted automatically while keeping the newest ones.
- I also had to practise Bash functions, input validation, Git branches, commits, and pull requests.

## Project Goals

- Create a compressed `.tar.gz` backup of a folder.
- Allow the user to choose a custom backup destination.
- Allow the user to choose how many backups to keep.
- Automatically remove older backups.
- Display a success message after creating a backup.
- Practise Bash scripting and Git workflows.

## Tech stack

- **Bash**: The script itself (`backup.sh`).
- **tar**: To create compressed backup archives.
- **Git and GitHub**: Version control, branches, commits, and pull requests.
- **VS Code and Terminal**: Where I wrote my code and ran everything.

## Screenshot



## Features

- Create timestamped `.tar.gz` backup archives.
- Use `-d` to specify a custom destination.
- Use `-k` to specify how many backups to keep.
- Use `-h` to display the help message.
- Validate the source folder and the KEEP value.
- Automatically keep only the newest backups.
- Display an error message when something goes wrong.

## Testing

- Tested the script with a valid source folder.
- Tested what happens when the source folder does not exist.
- Tested invalid KEEP values such as `abc`.
- Checked the contents of the backup using `tar -tzf`.
- Created seven backups with `-k 3` and confirmed that only three remained.

## Installation and setup

- Clone the repository:

```bash
git clone https://github.com/Fokeng126/bash-07-backup-tool.git
cd bash-07-backup-tool
chmod +x backup.sh
./backup.sh SOURCE
```

## Challenges faced

- **Input validation.** I had to make sure the source was a valid folder and that KEEP was a positive integer.

- **Creating compressed backups.** I learned how to use `tar` with `-czf` to create `.tar.gz` archives.

- **Clean archive paths.** I used `tar -C` so the archive contains the source folder without unnecessary parent directories.

- **Backup rotation.** I had to make sure the script keeps only the newest backups and removes older ones.

## What I learned

- How to use Bash functions to organise a script.
- How to handle command-line options with `getopts`.
- How to validate user input.
- How to create compressed archives with `tar`.
- How to use `local` variables inside functions.
- How to use Git branches, commits, and pull requests.
- How to test a Bash script step by step.

## Author

**&#x20;Joshua Kroos**
Junior Developer

GitHub: [@Fokeng12](https://github.com/Fokeng126)3
