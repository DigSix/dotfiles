# ============================================
# DIGSIX COLOR PALETTE
# Min Dark bg + Gruvbox syntax
# Source this file or reference it in scripts
# Usage: source ~/.config/colors/palette.sh
# ============================================

# --- Backgrounds ---
BG="#1d1d20"          # editor / main background
BG_SIDE="#161618"     # sidebar, panels, darker surfaces
BG_FLOAT="#2a2a2a"    # floating windows, popups
BG_SEL="#3c3836"      # selected / active background
BG_HOVER="#504945"    # hover state
BORDER="#3c3836"      # borders, separators

# --- Foreground ---
FG="#ebdbb2"          # normal text (warm off-white)
FG_DIM="#928374"      # comments, inactive, subtle text
FG_DARK="#504945"     # very dim elements

# --- Syntax / Accent Colors ---
RED="#fb4934"         # keywords, errors
GREEN="#b8bb26"       # strings, git add
YELLOW="#fabd2f"      # functions, warnings
BLUE="#83a598"        # parameters, accent, git change
PURPLE="#d3869b"      # numbers
AQUA="#8ec07c"        # types, info
ORANGE="#fe8019"      # macros, decorators

# --- Semantic aliases ---
ACCENT="$BLUE"
ERROR="$RED"
WARN="$YELLOW"
INFO="$AQUA"
HINT="$FG_DIM"

GIT_ADD="$GREEN"
GIT_CHANGE="$BLUE"
GIT_DELETE="$RED"
