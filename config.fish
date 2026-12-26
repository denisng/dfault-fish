if status is-interactive
	if test -d ~/.local/bin
		fish_add_path ~/.local/bin
	end

	# ALWAYS LAST
	starship init fish | source
end
