# Add AppImage to PATH
fish_add_path /opt/nvim

# Abbreviations
if status is-interactive
	abbr -a vim nvim
end
