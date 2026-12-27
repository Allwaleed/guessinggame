.PHONY: README.md
README.md: guessinggame.sh makefile
	@echo '# Guessing Game' > $@
	@echo >> $@
	@echo 'Guess how many regular files are in the current directory. Hidden files count, but folders and symbolic links do not.' >> $@
	@echo >> $@
	@echo 'Run the game with `bash guessinggame.sh`.' >> $@
	@echo >> $@
	@echo "Built on $$(date -u '+%Y-%m-%d at %H:%M:%S UTC')" >> $@
	@echo >> $@
	@echo "Lines in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> $@
