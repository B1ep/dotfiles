#!/usr/bin/env python3
import json
import subprocess
import sys
import select

def get_active_workspace():
    """Get current active workspace ID from Hyprland."""
    try:
        result = subprocess.run(['hyprctl', 'activeworkspace', '-j'],
                              capture_output=True, text=True, check=True, timeout=1)
        workspace = json.loads(result.stdout)
        return workspace.get('id', 1)
    except:
        return 1

def format_workspaces(active_id):
    """Format workspace display showing only 1-5."""
    parts = []
    for i in range(1, 6):  # Only show workspaces 1-5
        if i == active_id:
            parts.append(f"&lt;[0{i}]&gt;")
        else:
            parts.append(f"[0{i}]")
    return " ".join(parts)

def print_workspaces():
    """Output workspace status in Waybar JSON format."""
    active = get_active_workspace()
    text = format_workspaces(active)
    output = {"text": text, "class": "workspaces", "tooltip": ""}
    print(json.dumps(output), flush=True)

# Print initial state
print_workspaces()

# Listen to Hyprland events using socat
proc = subprocess.Popen(
    ['socat', '-U', '-', f'UNIX-CONNECT:{subprocess.getoutput("echo $XDG_RUNTIME_DIR")}/hypr/{subprocess.getoutput("echo $HYPRLAND_INSTANCE_SIGNATURE")}/.socket2.sock'],
    stdout=subprocess.PIPE,
    stderr=subprocess.DEVNULL,
    text=True,
    bufsize=1
)

try:
    for line in proc.stdout:
        if line.startswith('workspace>>'):
            print_workspaces()
except KeyboardInterrupt:
    proc.terminate()
    sys.exit(0)
