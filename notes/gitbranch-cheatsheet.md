#MERGING BRANCHES AND PULL REQUESTS

# creating a branch 
git switch -c dummy-pr 

# editing the contents of the branch 
mkdir tempfolder

# staging the branch changes in git 
git add .
git commit -m "message"

git push -u origin dummy-pr

# In Github 
1. Compare and Pull request
2. Check whether the branch is merging into the main (not the other way)
3. Click on 'Create Pull Request'
4. Look at the files changed. Click on 'Merge pull request' --> confirm

# Come back to Bash Terminal 
git switch main 

# download the merged main from GitHub
git pull 

# delete the branch that was merged
git branch -d dummy-pr



#CONFLICT RESOLUTION

# creating a conflict on purpose (changing the same file contents in two branches)
git switch -c dummy
nano README.md

# change or edit a line and save.

git commit -am "Change on branch"

git switch main 

nano README.md 

# change or edit the same line and save. 

git commit -am "Change on main"
git merge dummy 
# --> Git reports a conflict. README.md file will have both the edits, git is unsure which to keep
# Now edit the text to what you want to display and delete the rest. Save it. 
git add README.md
git commit -m "Resolve conflict"
git branch -d dummy

git push.

