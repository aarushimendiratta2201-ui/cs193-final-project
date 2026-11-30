# CS 193 Final Project: GitHub Streak Keeper
An automated Bash and GitHub Actions program that toggles between adding and removing a whitespace daily to keep users' GitHub contribution graph active.

## The Problem
I want to solve the problem of updating my GitHub portfolio every day to make my activity seem consistent. Developers cannot always update their GitHub every day or forget to commit some changes. I want my GitHub contribution graph (those green squares) to stay active every day.

## How It Works
The MVP is a Bash script (`src/update.sh`) paired with a GitHub Actions workflow (`.github/workflows/daily.yml`) configured to run automatically once per day at 11 PM. 

When triggered, the workflow checks out the repository and executes `src/update.sh`. The script checks if `README.md` exists, inspects the last line of the file, and alternates between appending a blank line and removing it. GitHub Actions then commits and pushes the updated file back to `main`, logging a daily contribution while keeping the file size constant.

## Tech Stack
* **Language:** Bash, YAML (for GitHub Actions)
* **Shell Commands & Built-ins:** `bash`, `echo`, `tail`, `sed`, `chmod`, `git config`, `git add`, `git commit`, `git push`
* **Version Control & Automation Platform:** GitHub & GitHub Actions (`cron` scheduler)
* **System Design:** draw.io flowchart
* **Data Storage:** Github 

## Setup & Usage Instructions
To clone and run this project locally in a fresh terminal:

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/aarushimendiratta2201-ui/cs193-final-project.git](https://github.com/aarushimendiratta2201-ui/cs193-final-project.git)
   cd cs193-final-project

