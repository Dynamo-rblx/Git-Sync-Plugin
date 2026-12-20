<!-- STEPS
    (1) - How to create a branch

    (2) - Known plugin limits
 -->

## Creating or Switching Branches

Open the config window. If your plugin is set up, there should be a text-box with the name of your current branch in it.

Click that text-box and type the name of your desired branch. If it already exists, the plugin will switch to it. If it doesn't, the plugin will create it on the remote repository first.

## Known Technical Limitations

- 100 characters per Instance name (Roblox caps it at 100). So watch your imported scripts.

- "/"s in script names are used to set the GitHub repository path when using the Studio hierarchy fallback, because Gitsync uses the "/" character for that.

- Two scripts with the same name and the same parent cannot be version-controlled as separate files, even if they are different classes.

- With the current API format GitSync uses, GitHub allows for pulling files up to 1 MB in size.

- The current API format GitSync uses caps directory contents at 1000. Including the repository root as a directory.

- GitSync's branch viewer shows the 30 branches on the first page returned by GitHub's branch list API.

- GitHub limits REST API calls to 5000 requests per hour per user



