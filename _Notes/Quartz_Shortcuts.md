### Option B: Shell aliases (no install needed)

 Add to ~/.bashrc or ~/.zshrc:

 ```bash
   alias qdev="cd ~/Projects/Quartz-Test && npx quartz build --serve"
   alias qbuild="cd ~/Projects/Quartz-Test && npx quartz build"
   alias qsync="cd ~/Projects/Quartz-Test && git add -A && git commit -m 'sync: $(date \"+%Y-%m-%d
 %H:%M\")' && git push origin v5"
   alias qclean="cd ~/Projects/Quartz-Test && rm -rf public .quartz-cache"
   alias qstatus="cd ~/Projects/Quartz-Test && git status"
   alias qlog="cd ~/Projects/Quartz-Test && git log --oneline -10"
 ```

 Then source ~/.bashrc (or restart terminal).

---
### Note

 The aliases only work in interactive shells (your actual terminal). The bash tool here runs non-interactive, so you'll need to:

 ```bash
   source ~/.bashrc
   # or open a new terminal tab/window
 ```

 Then qdev, qbuild, qsync etc. will work directly.