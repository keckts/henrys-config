# Import and load your autoconfig, use this if the rest of your config is empty!
import catppuccin
config.load_autoconfig()

# Setup Catppuccin theme (valid flavors: 'mocha', 'macchiato', 'frappe', 'latte')
# The last argument is for enabling the plain look for the menu rows
catppuccin.setup(c, 'mocha', True)

# ===============================
# Window and Tabs Configuration
# ===============================

# Remove title bar
c.window.title_format = '{current_title}'

# Compact tabs at the top
c.tabs.position = "top"
c.tabs.show = "multiple"  # 'multiple' for normal tabs, 'switching' for minimalism
c.tabs.padding = {"top": 2, "bottom": 2, "left": 5, "right": 5}

# Rounded corners (Qt6+)
c.tabs.indicator.width = 0
c.statusbar.padding = {"top": 2, "bottom": 2, "left": 8, "right": 8}

# ===============================
# Visual Customization (Colors & Fonts)
# ===============================

# Transparent webpage background (if your WM supports it)
c.colors.webpage.bg = "transparent"

# Set fonts (replace with your preferred fonts if needed)
c.fonts.default_family = "JetBrainsMono Nerd Font"
c.fonts.default_size = "10pt"

# Fonts for tabs, status bar, prompts, and downloads
c.fonts.tabs.selected = 'JetBrainsMono Nerd Font, 12pt'
c.fonts.tabs.unselected = 'JetBrainsMono Nerd Font, 12pt'
c.fonts.statusbar = 'JetBrainsMono Nerd Font, 12pt'
c.fonts.prompts = 'JetBrainsMono Nerd Font, 12pt'
c.fonts.downloads = 'JetBrainsMono Nerd Font, 12pt'

# ===============================
# Scrolling and UI Tweaks
# ===============================

# Smooth scrolling and overlay scrollbars
c.scrolling.bar = "overlay"
c.scrolling.smooth = True

# ===============================
# Status Bar & Colors Configuration
# ===============================

# Status bar configuration - minimal, sleek, and transparent
c.statusbar.show = 'always'  # Changed from 'never' to show the awesome styling
c.statusbar.position = 'bottom'

# Minimal padding for sleek look
c.statusbar.padding = {"top": 1, "bottom": 1, "left": 4, "right": 4}

# Normal mode - almost fully transparent black background
c.colors.statusbar.normal.bg = "rgba(0, 0, 0, 0.2)"
c.colors.statusbar.normal.fg = "rgba(255, 255, 255, 0.5)"

# URL colors in status bar - subtle, muted tones
c.colors.statusbar.url.fg = "rgba(255, 255, 255, 0.4)"
c.colors.statusbar.url.success.http.fg = "rgba(137, 180, 250, 0.6)"  # Muted blue for http
c.colors.statusbar.url.success.https.fg = "rgba(166, 227, 161, 0.6)"  # Muted green for https
c.colors.statusbar.url.hover.fg = "rgba(249, 226, 175, 0.7)"  # Soft yellow on hover
c.colors.statusbar.url.warn.fg = "rgba(250, 179, 135, 0.7)"  # Soft orange for warnings
c.colors.statusbar.url.error.fg = "rgba(243, 139, 168, 0.7)"  # Soft red for errors

# Mode-specific status bar colors - slightly more visible but still subtle
c.colors.statusbar.command.bg = "rgba(0, 0, 0, 0.4)"
c.colors.statusbar.command.fg = "rgba(137, 180, 250, 0.9)"  # Blue text in command mode
c.colors.statusbar.insert.bg = "rgba(0, 0, 0, 0.4)"
c.colors.statusbar.insert.fg = "rgba(166, 227, 161, 0.9)"  # Green text in insert mode
c.colors.statusbar.passthrough.bg = "rgba(0, 0, 0, 0.4)"
c.colors.statusbar.passthrough.fg = "rgba(137, 220, 235, 0.9)"  # Cyan for passthrough
c.colors.statusbar.private.bg = "rgba(80, 0, 120, 0.3)"
c.colors.statusbar.private.fg = "rgba(203, 166, 247, 0.9)"  # Purple for private mode
c.colors.statusbar.caret.bg = "rgba(0, 0, 0, 0.4)"
c.colors.statusbar.caret.fg = "rgba(249, 226, 175, 0.9)"  # Yellow for caret mode
c.colors.statusbar.caret.selection.bg = "rgba(0, 0, 0, 0.4)"
c.colors.statusbar.caret.selection.fg = "rgba(249, 226, 175, 0.9)"

# Progress bar - subtle and minimal
c.colors.statusbar.progress.bg = "rgba(255, 255, 255, 0.1)"

# Tab bar transparency
c.colors.tabs.bar.bg = "rgba(0, 0, 0, 0.3)"

# ===============================
# Downloads Bar Configuration
# ===============================

# Customize downloads bar colors
c.colors.downloads.bar.bg = "rgba(0, 0, 0, 0.5)"
c.colors.downloads.start.bg = 'rgba(0, 100, 255, 0.7)'  # Blue when download starts
c.colors.downloads.start.fg = 'white'
c.colors.downloads.stop.bg = '#00ff00'  # Green on success
c.colors.downloads.stop.fg = 'black'
c.colors.downloads.error.bg = '#ff0000'  # Red on error
c.colors.downloads.error.fg = 'white'

# ===============================
# Tab Transparency and Colors
# ===============================

# Set transparency for tabs
c.tabs.wrap = True
c.colors.tabs.even.bg = "rgba(0, 0, 0, 0.3)"  # Transparent for even tabs
c.colors.tabs.odd.bg = "rgba(0, 0, 0, 0.3)"   # Transparent for odd tabs
c.colors.tabs.selected.odd.bg = "rgba(0, 0, 0, 0.7)"  # Selected tab darkened
c.colors.tabs.selected.even.bg = "rgba(0, 0, 0, 0.7)"  # Selected tab darkened
c.colors.tabs.indicator.start = "#ff00ff"  # Indicator color when loading
c.colors.tabs.indicator.stop = "#00ff00"   # Indicator color when done loading

# ===============================
# Keybinding Configuration
# ===============================

# Open popular websites in new tabs with easy keybindings
config.bind('gH', 'open -t https://github.com')
config.bind('gC', 'open -t https://chatgpt.com')
config.bind('gL', 'open -t https://leetcode.com')
config.bind('gcl', 'open -t https://claude.ai')
config.bind('gY', 'open -t https://youtube.com')
config.bind('gS', 'open -t https://learning.stmichaels.vic.edu.au')
config.bind('gW', 'open -t https://wakatime.com')
config.bind('gL', 'open -t http://localhost:8000')
config.bind('t', 'open -t https://start.duckduckgo.com')
config.bind('gTO', 'open -t https://www.todoist.com')
config.bind('gR', 'open -t https://www.reddit.com')
# google
config.bind('gGD', 'open -t https://drive.google.com')
config.bind('gM', 'open -t https://messages.google.com')
config.bind('gGM', 'open -t https://mail.google.com')
config.bind('gGD', 'open -t https://docs.google.com')
config.bind('gGS', 'open -t https://sheets.google.com')
config.bind('gGSL', 'open -t https://slides.google.com')
config.bind('gF', 'open -t https://fydo.cloud/Hospital/DavidSheffield')
config.bind('gO', 'open -t https://outlook.office.com/mail/0/?deeplink=mail%2F0%2F%3Fnlp%3D0');



# Additional useful keybindings
config.bind('yp', 'yank pretty-url')  # Yank pretty URL
config.bind('gd', 'download-clear')  # Clear downloads
config.bind('gf', 'hint links spawn mpv {hint-url}')  # Open link in mpv
config.bind('M', 'bookmark-add')  # Add bookmark
config.bind('B', 'set-cmd-text -s :quickmark-load -t')  # Open quickmark in new tab
config.bind('m', 'set-cmd-text -s :quickmark-save')  # Save quickmark
config.bind('<Ctrl-Shift-j>', 'tab-move +')  # Move tab right
config.bind('<Ctrl-Shift-k>', 'tab-move -')  # Move tab left
config.bind('<Ctrl-h>', 'back')  # Go back
config.bind('<Ctrl-l>', 'forward')  # Go forward

# ===============================
# Security and Privacy Settings
# ===============================

# Strict cookie handling and blocking third-party cookies
c.content.cookies.accept = "no-3rdparty"
c.content.blocking.enabled = True
c.content.headers.do_not_track = True
c.content.geolocation = False
c.content.autoplay = False

# ===============================
# Custom User Scripts Bindings
# ===============================

# Video playback in mpv
config.bind(',m', 'spawn --userscript view_in_mpv')



# Translate selected text (Google Translate or DeepL)
config.bind(',t', 'hint links userscript translate')

# Reader mode / readability
config.bind(',r', 'spawn --userscript readability')

# Open textareas in external editor
config.bind(',e', 'spawn --userscript view_in_editor')

# Reload configuration
config.bind(',c', 'config-source')

# Show messages (for debugging or checking logs)
config.bind('-m', 'messages')

# ===============================
# Miscellaneous Settings
# ===============================

# Set start page to DuckDuckGo
c.url.start_pages = "https://start.duckduckgo.com"
c.url.default_page = "https://start.duckduckgo.com"

# Set Cmd+Space to open in a new tab
config.bind('<Ctrl-Space>', 'set-cmd-text -s :open -t')

# Allow JavaScript access to clipboard
c.content.javascript.clipboard = "access"

# ===============================
# Additional Styling & Features
# ===============================

# Hint characters (for link following) - easier to type
c.hints.chars = 'asdfghjkl'
c.hints.border = '1px solid #a6e3a1'
c.hints.radius = 3

# Completion styling
c.colors.completion.fg = "#cdd6f4"
c.colors.completion.odd.bg = "#1e1e2e"
c.colors.completion.even.bg = "#181825"
c.colors.completion.category.bg = "#89b4fa"
c.colors.completion.category.fg = "#1e1e2e"
c.colors.completion.category.border.top = "#89b4fa"
c.colors.completion.category.border.bottom = "#89b4fa"
c.colors.completion.item.selected.bg = "#45475a"
c.colors.completion.item.selected.fg = "#cdd6f4"
c.colors.completion.item.selected.border.top = "#45475a"
c.colors.completion.item.selected.border.bottom = "#45475a"
c.colors.completion.match.fg = "#f38ba8"

# Messages/prompts styling
c.colors.messages.error.bg = "#f38ba8"
c.colors.messages.error.fg = "#1e1e2e"
c.colors.messages.error.border = "#f38ba8"
c.colors.messages.warning.bg = "#fab387"
c.colors.messages.warning.fg = "#1e1e2e"
c.colors.messages.warning.border = "#fab387"
c.colors.messages.info.bg = "#89b4fa"
c.colors.messages.info.fg = "#1e1e2e"
c.colors.messages.info.border = "#89b4fa"

# Tab width and behavior
c.tabs.max_width = 200
c.tabs.min_width = 50
c.tabs.title.format = '{audio}{index}: {current_title}'
c.tabs.title.format_pinned = '{audio}{index}'
c.tabs.favicons.scale = 1.0

# Search engines - quick access with keywords
c.url.searchengines = {
    'DEFAULT': 'https://duckduckgo.com/?q={}',
    'g': 'https://www.google.com/search?q={}',
    'gh': 'https://github.com/search?q={}',
    'r': 'https://www.reddit.com/search?q={}',
    'w': 'https://en.wikipedia.org/wiki/{}',
    'yt': 'https://www.youtube.com/results?search_query={}',
    'am': 'https://www.amazon.com/s?k={}',
    'so': 'https://stackoverflow.com/search?q={}',
    'py': 'https://docs.python.org/3/search.html?q={}',
    'npm': 'https://www.npmjs.com/search?q={}',
    'mdn': 'https://developer.mozilla.org/en-US/search?q={}',
}

# Zoom defaults
c.zoom.default = "100%"
c.zoom.levels = ["25%", "33%", "50%", "67%", "75%", "90%", "100%", "110%", "125%", "150%", "175%", "200%", "250%", "300%", "400%", "500%"]

# Editor for textareas (change to your preferred editor)
c.editor.command = ['code', '--wait', '{}']  # VS Code, or use 'nvim', 'vim', etc.

# Downloads directory
c.downloads.position = 'bottom'
c.downloads.remove_finished = 5000  # Auto-remove after 5 seconds

# Better default zoom text rendering
c.fonts.web.family.standard = 'JetBrainsMono Nerd Font'
c.fonts.web.family.serif = 'Georgia'
c.fonts.web.family.sans_serif = 'Arial'
c.fonts.web.family.fixed = 'JetBrainsMono Nerd Font'

# Dark mode for all websites
c.colors.webpage.preferred_color_scheme = "dark"
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.policy.images = "never"  # Don't invert images

# Session saving
c.auto_save.session =False 

# ===============================
# Quick Commands
# ===============================

# Toggle dark mode on/off
config.bind(',d', 'config-cycle colors.webpage.darkmode.enabled')


config.bind(',p', 'spawn --userscript qute-pass')

# Toggle status bar visibility
config.bind(',s', 'config-cycle statusbar.show always never')

# Toggle tabs visibility
config.bind(',T', 'config-cycle tabs.show multiple never')

# Zoom shortcuts
config.bind('+', 'zoom-in')
config.bind('-', 'zoom-out')
config.bind('=', 'zoom')

# Ad-blocking toggle
config.bind(',b', 'config-cycle content.blocking.enabled')

# Screenshot commands
config.bind(',ss', 'screenshot')
config.bind(',sf', 'screenshot --fullpage')

# ==============================
# YouTube
# ==============================
config.bind("<Up>",     "jseval document.querySelector('video').playbackRate += 0.25;") 
config.bind("<Down>",   "jseval document.querySelector('video').playbackRate -= 0.25;") 

# Other
config.bind("cm", "clear-messages") 
config.bind('<Ctrl-Shift-S>', 'shortcuts')
config.bind('d', 'tab-close')
config.bind('u', 'undo')

config.bind('t', 'open -t')
config.bind('r', 'reload')
config.bind('H', 'tab-prev')
config.bind('L', 'tab-next')
config.bind('D', 'downloads')

config.bind('W', 'window-prev')  # Previous window
config.bind('E', 'window-next')  # Next window
config.bind('<F11>', 'fullscreen')

# Rebind history navigation keys
config.bind('J', 'back')  # Go back in history
config.bind('K', 'forward')  # Go forward in history
# Custom keybinding to open DuckDuckGo images search
#config.bind('gi', 'open -t https://duckduckgo.com/?q={}&iax=images&ia=images')


config.bind('gi', 'jseval document.querySelector("a[name=\'Images\']").click()')
# Bind 'Ctrl+Shift+I' to open DevTools
config.bind('<Ctrl-Shift-I>', 'devtools')

# important stuff
c.content.javascript.enabled = True
c.content.javascript.can_open_tabs_automatically = True
c.content.cookies.accept = "all"
c.content.blocking.enabled = True  # Disable blocking for specific sites
c.content.autoplay = True  # Allow videos to autoplay
# Enable blocking of known ad servers (Qutebrowser comes with a pre-defined list)
c.content.blocking.method = 'adblock'  # This is the default, but can be set explicitly


# Bindings for switching to tabs 1 through 15, starting at index 1
config.bind('g1', 'tab-focus 1')  # Go to tab 1 (index 1)
config.bind('g2', 'tab-focus 2')  # Go to tab 2 (index 2)
config.bind('g3', 'tab-focus 3')  # Go to tab 3 (index 3)
config.bind('g4', 'tab-focus 4')  # Go to tab 4 (index 4)
config.bind('g5', 'tab-focus 5')  # Go to tab 5 (index 5)
config.bind('g6', 'tab-focus 6')  # Go to tab 6 (index 6)
config.bind('g7', 'tab-focus 7')  # Go to tab 7 (index 7)
config.bind('g8', 'tab-focus 8')  # Go to tab 8 (index 8)
config.bind('g9', 'tab-focus 9')  # Go to tab 9 (index 9)
config.bind('g10', 'tab-focus 10')  # Go to tab 10 (index 10)
config.bind('g11', 'tab-focus 11')  # Go to tab 11 (index 11)
config.bind('g12', 'tab-focus 12')  # Go to tab 12 (index 12)
config.bind('g13', 'tab-focus 13')  # Go to tab 13 (index 13)
config.bind('g14', 'tab-focus 14')  # Go to tab 14 (index 14)
config.bind('g15', 'tab-focus 15')  # Go to tab 15 (index 15)


config.bind('<Ctrl-Shift-W>', 'tab-only')

c.auto_save.session = False

config.set('content.notifications.enabled', False)
# Stop certificate error prompts
config.set('content.tls.certificate_errors', 'load-insecurely')
