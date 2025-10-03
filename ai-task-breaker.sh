#!/bin/bash

# Task Breakdown Script using Taskmaster AI
# Usage: ./task-breakdown.sh "Your task description here"

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if task description is provided
if [ $# -eq 0 ]; then
    print_error "Please provide a task description."
    echo "Usage: $0 \"Your task description here\""
    echo "Example: $0 \"Build a React dashboard with user authentication and data visualization\""
    exit 1
fi

TASK_DESCRIPTION="$1"
PROJECT_ROOT="$(pwd)"

print_status "Starting task breakdown process..."
print_status "Task description: $TASK_DESCRIPTION"

# Check if OpenAI API key is set
if [ -z "$OPENAI_API_KEY" ]; then
    print_error "OPENAI_API_KEY environment variable is not set."
    echo "Please set your OpenAI API key:"
    echo "export OPENAI_API_KEY='your-api-key-here'"
    exit 1
fi

# Check if task-master is installed globally
if ! command -v task-master &> /dev/null; then
    print_warning "task-master not found globally. Installing..."
    npm install -g task-master-ai
    if [ $? -ne 0 ]; then
        print_error "Failed to install task-master-ai globally"
        exit 1
    fi
    print_success "task-master-ai installed successfully"
fi

# Initialize Taskmaster if not already initialized
if [ ! -d ".taskmaster" ]; then
    print_status "Initializing Taskmaster project..."
    task-master init --yes --name="AI-Driven Workflow" --description="Project for breaking down complex tasks using AI"
    if [ $? -ne 0 ]; then
        print_error "Failed to initialize Taskmaster"
        exit 1
    fi
    print_success "Taskmaster initialized successfully"
fi

# Configure OpenAI as the main model
print_status "Configuring OpenAI model..."
task-master models --set-main="gpt-4o" --set-research="gpt-4o" --set-fallback="gpt-3.5-turbo"
if [ $? -ne 0 ]; then
    print_error "Failed to configure OpenAI model"
    exit 1
fi
print_success "OpenAI model configured"

# Create a temporary PRD file with the task description
PRD_FILE=".taskmaster/docs/temp-task-prd.txt"
mkdir -p "$(dirname "$PRD_FILE")"

cat > "$PRD_FILE" << EOF
# Task Breakdown Request

## Task Description
$TASK_DESCRIPTION

## Requirements
- Break down this task into manageable, actionable subtasks
- Each subtask should be specific and implementable
- Include proper dependencies between tasks
- Prioritize tasks appropriately (high, medium, low)
- Provide clear implementation details for each task

## Expected Output
A comprehensive task breakdown that can be used for project planning and implementation.
EOF

print_status "Created temporary PRD file: $PRD_FILE"

# Parse the PRD to generate tasks
print_status "Generating tasks from description..."
task-master parse-prd "$PRD_FILE" --num-tasks=8 --research
if [ $? -ne 0 ]; then
    print_error "Failed to parse PRD and generate tasks"
    exit 1
fi

# Analyze complexity of generated tasks
print_status "Analyzing task complexity..."
task-master analyze-complexity --research
if [ $? -ne 0 ]; then
    print_warning "Complexity analysis failed, but tasks were generated"
fi

# Expand complex tasks into subtasks
print_status "Expanding complex tasks into subtasks..."
task-master expand --all --research --force
if [ $? -ne 0 ]; then
    print_warning "Task expansion failed, but basic tasks are available"
fi

# Display the generated tasks
print_success "Task breakdown completed!"
echo ""
print_status "Generated tasks:"
echo "=================="
task-master list --with-subtasks

echo ""
print_status "Next steps:"
echo "1. Review the generated tasks with: task-master list"
echo "2. View specific task details with: task-master show <task-id>"
echo "3. Get the next task to work on with: task-master next"
echo "4. Mark tasks as complete with: task-master set-status --id=<task-id> --status=done"

# Clean up temporary PRD file
rm -f "$PRD_FILE"
print_status "Cleaned up temporary files"

print_success "Task breakdown process completed successfully!"
