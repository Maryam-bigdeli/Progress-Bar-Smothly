#!/usr/bin/env bash
# ============================================================
# 🌈 smooth-progress-bar.sh — Progress Bar with Smooth Colors
# ============================================================

# Reset color
RESET="\033[0m"

# ============================================================
# Function: color_gradient
# ------------------------------------------------------------
# Returns an ANSI 256-color code smoothly interpolated between
# red (196) → yellow (226) → green (46)
# ============================================================
color_gradient() {
  local percent=$1
  local color

  if (( percent < 50 )); then
    # 0–50% : red (196) → yellow (226)
    local step=$(( (226 - 196) * percent / 50 ))
    color=$((196 + step))
  else
    # 50–100% : yellow (226) → green (46)
    local step=$(( (46 - 226) * (percent - 50) / 50 ))
    color=$((226 + step))
  fi

  # Return escape code for 256-color foreground
  printf "\033[38;5;%dm" "$color"
}

# ============================================================
# Function: progress_bar
# ------------------------------------------------------------
progress_bar() {
  local total=100
  local width=40

  for ((i = 0; i <= total; i+=1)); do
    local percent=$i
    local filled=$(( i * width / total ))
    local empty=$(( width - filled ))

    local color=$(color_gradient "$percent")

    # Build filled + empty parts
    local bar=$(printf "%0.s█" $(seq 1 $filled))
    local space=$(printf "%0.s " $(seq 1 $empty))

    # Print dynamically with smooth color
    printf "\r${color}[%-*s] %3d%%%s" "$width" "$bar$space" "$percent" "$RESET"
    sleep 0.05
  done

  echo -e "\n✅ Done!"
}

# ============================================================
# Example usage
# ============================================================
echo "Processing..."
progress_bar
