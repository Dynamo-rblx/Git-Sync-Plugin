## v1-13-1: [December 22nd, 2026](https://devforum.roblox.com/t/gitsync-plugin-big-news-for-the-missing-link-between-github-and-roblox-studio/5043371)
- Sequential commits are now obsolete. Batch pushing is in. What that means for you is that pushing 20 scripts now creates 1 commit instead of 20, and makes tracking changes easier.
- Custom commit messages added. A blank text-box will refer to the old automatic commit message as a fallback (“Updated `N` scripts”). Although `N` is just the number of scripts you selected, not the actual number of scripts with documented changes.
- Pushes use Studio script editor text. So if you have a script open, that source will be pushed. The point of this is to avoid missing local changes that haven’t been registered as part of `script.Source` yet if you’re using Drafts. The plugin pushes your local source rather than the “officially recorded” source.
- Pulling has been split into 2 methods. One of these, existing users will find familiar. It’s called Pull Directory. It imports the directory currently being viewed in the Repository Viewer, maps the currently-selected Instance as the directory itself, and does not overwrite code. So pulling a repository’s root directory does the same thing that pull from v1-12-45 did.
- The other pull method is called Pull Selected. It pulls the latest code from the set GitHub repository and branch based on the files that correspond with the scripts selected in Studio. It overwrites the code in these scripts, essentially updating it.
- The confirm window for “pull directory” also now shows the source and destination for the operation.
- Feel free to interact with empty repos!
- Attributes `GitSyncRepository` and `GitSyncPath` are used to facilitate cleaner operations by tracking filepaths. They are assigned automatically for both kinds of pulling. You can read more about them on the docs, but basically they link scripts in studio to specific repositories and filepaths so that pull and push operations can decide whether to skip them.
- You can have scripts with more interesting names like `---%` and `Fire "Game Started" event` now and still use the plugin to maintain them.
- Metadata now tracks RunContext as well
- Metadata stripping works properly. (Each metadata tag has to be on a blank line, though. Good to know if you want to add them manually.)
- Fixed a problem with folders named after services and another problem with combining same-named scripts in different directories.
- Failed branch creation keeps current branch selected (I know this is what you’d already expect. Bear with me.)
- There’s only one repository viewer window now. There is a back button, and the refresh button has been moved into the widget.
- Script/file-previewing now uses Studio’s script editor
- Buttons have tooltips and there are icons corresponding with script-type in the Menu list now
- Fixed issue for closing confirm window without clicking a button.


## v1-12-45: [January 28th, 2026](https://devforum.roblox.com/t/gitsync-update-1-12-45/4989670)
- Bug fix: Fixed pushing for nested objects with a game Service as a name
- Bug fix: Made initialization nicer
- Script structure now automatically maintained on pulling (directories created from pulling a script with children now populate the script with its children on pull)
- Repository Viewer refreshes automatically with settings changes
- Improved missing settings and missing branch handling
- Renamed toolbar buttons: Menu, Config, and Info
- Improved branch-creation output


## v1-12-44: [July 10th, 2025](https://devforum.roblox.com/t/gitsync-update-1-12-44/3808304)
- Bug fix: Deleted "Properties" module that was disrupting the capabilities of the plugin
- Bug fix: Fixed yielding problem in base64 functions


## v1-12-43: [July 9th, 2025](https://devforum.roblox.com/t/gitsync-update-1-12-43/3807173/1)
- Bug fix: Changed typo that caused push button to react when pull button fails.
- Bug fix: Fixed an error that prevented pulling


## v1-12-42: [June 26th, 2025](https://devforum.roblox.com/t/gitsync-update-1-12-42/4989704)
- Bug fix: Cancel disabled pushing
- Bug fix: Push/pull cancel resets cursor now
- Made code prettier


## v1-12-41: [June 25th, 2025](https://devforum.roblox.com/t/gitsync-update-1-12-41/3781468/1) 
- Bug fix: plugin no longer saves repository as token
- Added update notifications to make sure developers are using the latest version of the plugin
- Privacy protection: tokens and repository settings are hidden when they are not being edited
- Explorer refresh: the explorer now auto-refreshes when you select a new branch, meaning there is no need for the refresh button!
- Released video tutorial: [https://www.youtube.com/watch?v=4wPmGFZUrww](https://www.youtube.com/watch?v=4wPmGFZUrww)


## v1-12-39: [June 20th, 2025](https://devforum.roblox.com/t/gitsync-update-1-12-39/3762079/1) 
- Added Mouse Icons
- Added “Information” Widget
- Renamed main window to “Action Menu”
- Improved UI design
- Added explorer refresh button
- Fixed branch UI functionality
- Improved code structure
- Improved failed attempt feedback
- Pushed items are now selected in Studio when they are created
- I am thinking about making a video tutorial


## v1-11-1: [May 15th, 2025](https://devforum.roblox.com/t/gitsync-update-1-11-1/3651854)
- Noticed a post-update issue where you have to pull the repository before the plugin works
- Made script viewer larger
- Fixed pushing (updating)
- Fixed branch system (list still duplicates)
- Added metadata cropping
- Added comments to code
- Simplified (condensed) code


## Initial Release: March 11th, 2025
- Added confirmation popups


## Initial Release: March 8th, 2025
- Fixed issue where Repository Viewer failed to clear existing contents before updating


## Initial Release: February 28th, 2025
- Plugin can now sift through folders and replicate directories while pushing/pulling
- Repository Viewer Added


## Initial Release: February 23rd, 2025
- Initial release

