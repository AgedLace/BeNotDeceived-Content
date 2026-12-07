# Quartz-Test - Short commands for common operations
# Usage: just <command>

default:
	@just --list

dev:
	npx quartz build --serve

build:
	npx quartz build

clean:
	rm -rf public .quartz-cache

sync:
	git add -A && git commit -m "sync: $(date '+%Y-%m-%d %H:%M')" && git push origin v5

deploy:
	git push origin v5

check:
	npm run check

format:
	npm run format

plugins:
	npx quartz plugin install

# View current git status
status:
	git status

# View recent commits
log:
	git log --oneline -10

# Open public folder (macOS)
open:
	open public

# Show config
config:
	cat quartz.config.yaml