#!/bin/bash
# Start Claude CLI in a tmux session called "hook" with mouse support enabled

SESSION_NAME="hook"

# Check if the session already exists
tmux has-session -t "$SESSION_NAME" 2>/dev/null

if [ $? != 0 ]; then
    echo "Creating new tmux session: $SESSION_NAME"

    # Create new session with mouse mode enabled
    tmux new-session -d -s "$SESSION_NAME"

    # Enable mouse mode for scrolling without Alt
    tmux set-option -t "$SESSION_NAME" mouse on

    # Optional: Set some other useful options
    tmux set-option -t "$SESSION_NAME" history-limit 50000

    # Start Claude in the session
    tmux send-keys -t "$SESSION_NAME" 'claude' C-m

    echo "Session created. Attaching..."
else
    echo "Session $SESSION_NAME already exists. Attaching..."
fi

# Attach to the session
tmux attach-session -t "$SESSION_NAME"
