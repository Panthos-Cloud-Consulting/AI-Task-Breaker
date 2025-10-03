# AI Task Breaker

A powerful shell script that uses Taskmaster AI to break down complex task descriptions into manageable, actionable subtasks.

## Setup

1. **Set your OpenAI API key:**
   ```bash
   export OPENAI_API_KEY='your-openai-api-key-here'
   ```

2. **Make the script executable (already done):**
   ```bash
   chmod +x ai-task-breaker.sh
   ```

## Usage

```bash
./ai-task-breaker.sh "Your task description here"
```

### Examples

```bash
# Break down a web development task
./ai-task-breaker.sh "Build a React dashboard with user authentication, data visualization, and real-time notifications"

# Break down a mobile app task
./ai-task-breaker.sh "Create a mobile app for task management with offline sync and team collaboration"

# Break down a data analysis task
./ai-task-breaker.sh "Analyze customer data to identify trends and create predictive models for sales forecasting"
```

## What the script does

1. **Initializes Taskmaster** (if not already initialized)
2. **Configures OpenAI** as the AI model
3. **Creates a temporary PRD** from your task description
4. **Generates 8 tasks** using AI analysis
5. **Analyzes complexity** of each task
6. **Expands complex tasks** into detailed subtasks
7. **Displays the results** in an organized format

## After running the script

- View all tasks: `task-master list`
- View specific task: `task-master show <task-id>`
- Get next task: `task-master next`
- Mark task complete: `task-master set-status --id=<task-id> --status=done`

## Requirements

- Node.js and npm installed
- OpenAI API key
- Internet connection for AI processing

The script will automatically install `task-master-ai` globally if it's not already installed.
