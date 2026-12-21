<!-- STEPS
    Assuming you have:
    >> Set up the plugin in your desired Roblox place

    (1) - Navigating the Viewer

    (2) - Previewing Files
 -->

## Before We Start

To use the Repository Viewer, you need to have the plugin set up: repository, token, and all.

If you haven't set it up yet, do that first by following the <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="plugin-setup">Plugin Setup</button> page.

## Navigating the Viewer

To open the viewer, open GitSync's Menu window and click the "folder + magnifying glass" button in the bottom center.

What is displayed in the viewer upon opening is the contents of the root directory of the connected remote repository. Sub-directories are bold and blue, while files are plain and gray. Yes: the display is scrollable.

Clicking on a sub-directory will re-populate the viewer with the contents of that sub-directory. To navigate to the parent of a directory, press the left-pointing "back" arrow button in the bottom left of the repository viewer.

Clicking on a file will open a preview of the file's text in a Studio text-editor window. **Editing these previews is inconsequential, as they are temporary.**

The content displayed in the viewer reflects the current state of the specified repository and branch.

To refresh the repository viewer, click the "circular arrows" button in the bottom center of the repository viewer. When the repository is changed in Menu or the branch is changed in Config, the viewer will reset to display the contents of the root directory.

> Additionally, we already know what the cloud button on the bottom right does (pull directory). If you missed it, check out <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="pulling">Pulling</button>.

If there are problems for you, try going to <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="troubleshooting">Troubleshooting</button>.