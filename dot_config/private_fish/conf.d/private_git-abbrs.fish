# Git abbreviations - mirror of .gitconfig aliases with 'g' prefix
# These expand to show the full command for better learning and history reuse

abbr -a g 'git'

# Add
abbr -a ga 'git add'
abbr -a gaa 'git add --all'

# Blame
abbr -a gbl 'git blame'

# Branch operations
abbr -a gbr 'git branch'
abbr -a gbra 'git branch -a'
abbr -a gbrd 'git branch -D'
abbr -a gbrm 'git branch -m'
abbr -a gbrg 'git branch --merged'
abbr -a gbrn 'git branch --no-merged'
abbr -a gbrv 'git branch -v'

# Commit operations
abbr -a gca 'git commit --amend -v'
abbr -a gcm 'git commit -v'
abbr -a gcmm 'git commit -v -m'
abbr -a gcmmf 'git commit -v -m fix' 
abbr -a gcne 'git commit --amend --no-edit'

# Checkout
abbr -a gco 'git checkout'
abbr -a gcob 'git checkout -b'
abbr -a gcof 'git checkout --force'

# Cherry-pick
abbr -a gcp 'git cherry-pick'
abbr -a gcpa 'git cherry-pick --abort'
abbr -a gcpc 'git cherry-pick --continue'

# Diff
abbr -a gdf 'git diff'
abbr -a gdfs 'git diff --staged'
abbr -a gdfc 'git diff --cached'
abbr -a gdfn 'git diff --name-only'

# Fetch
abbr -a gft 'git fetch --prune'
abbr -a gfto 'git fetch --prune origin'
abbr -a gftu 'git fetch --prune upstream'

# Log operations
abbr -a glg "git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset' --abbrev-commit --date=iso8601"
abbr -a glgg "git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset' --abbrev-commit --date=iso8601 --name-only"
abbr -a gl 'git log'
abbr -a glod 'git log --graph --decorate'
abbr -a glol 'git log --oneline'
abbr -a gla 'git log --all'
abbr -a glp 'git log -p'
abbr -a gls 'git log --stat'

# Pull/Push
abbr -a gpl 'git pull --prune'
abbr -a gplr 'git pull --rebase'
abbr -a gps 'git push'
abbr -a gpsd 'git push --force --delete'
abbr -a gpsf 'git push --force'
abbr -a gpsfo 'git push --force origin'
abbr -a gpsfu 'git push --force upstream'
abbr -a gpsu 'git push --set-upstream'
abbr -a gpsup 'git push --set-upstream origin HEAD'

# Rebase
abbr -a grb 'git rebase'
abbr -a grba 'git rebase --abort'
abbr -a grbc 'git rebase --continue'
abbr -a grbi 'git rebase -i'
abbr -a grbo 'git rebase origin/main'
abbr -a grbu 'git rebase upstream/main'

# Rm
abbr -a grm 'git rm'

# Reset
abbr -a grs 'git reset'
abbr -a grsh 'git reset --hard'
abbr -a grsho 'git reset --hard origin/main'
abbr -a grshu 'git reset --hard upstream/main'

# Restore (modern alternative to checkout for files)
abbr -a gre 'git restore'
abbr -a gres 'git restore --staged'

# Remote
abbr -a grt 'git remote'
abbr -a grtv 'git remote -v'
abbr -a grta 'git remote add'
abbr -a grts 'git remote show'
abbr -a grtr 'git remote remove'
abbr -a grtn 'git remote rename'

# Show
abbr -a gsw 'git show'
abbr -a gswf 'git show --pretty="" --name-only'
abbr -a gsws 'git show --name-status --pretty='

# Stash
abbr -a gsh 'git stash'
abbr -a gsha 'git stash apply'
abbr -a gshl 'git stash list'
abbr -a gshd 'git stash drop'
abbr -a gshp 'git stash pop'

# Submodule
abbr -a gsmu 'git submodule update'
abbr -a gsmuf 'git submodule update --force'

# Status
abbr -a gst 'git status'

# Switch (modern alternative to checkout for branches)
abbr -a gswt 'git switch'
abbr -a gswtc 'git switch -c'
abbr -a gswt- 'git switch -' # move back to previous branch

