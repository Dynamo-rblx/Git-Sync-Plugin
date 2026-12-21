<!-- STEPS
    Assuming you have:
    >> Set up the plugin in your desired Roblox place

    (0) - Note about different pull modes

    (1) - How to select where to pull from

    (2) - How to select pull destination(s)

    (3) - How to pull
 -->

## Before We Start

There are 2 ways to pull from a repository using GitSync: "pull selected," and "pull directory."

And they have some major differences.

| **Pull Selected** | **Pull Directory** |
| --- | --- |
| The down arrow button in the Menu window | The cloud arrow button in the Repository Viewer window |
| Pulls existing selected scripts from GitHub | Pulls currently viewed directory in Repository Viewer from GitHub |
| Overwrites current Studio source code | Creates new Instances rather than overwriting script content |

## Selecting Your Source

When you pull, the relevant data for the source are the repository, the branch, and the file path. For either method of pulling, you will need to set these things intentionally. Setting the repository is covered in <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="plugin-setup">Plugin Setup</button>. Setting the branch is as easy as opening the plugin's Config window, ensuring branches are loaded, and clicking one of the branch-name buttons that are displayed. Details regarding the file path handling are covered below.

If you're pulling **selected scripts**, you select your source by selecting scripts in Roblox Studio's Explorer widget. The corresponding scripts in the remote will be matched to them, either automatically (according to Studio hierarchy) or according to the `GitSyncPath` attribute (assigned to scripts and preserves the remote destination of imported scripts for pushing and pulling).

If you're pulling a **directory**, you need to open <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="repository-viewer">Repository Viewer</button> by clicking the folder button in the Menu window, and navigate to the directory you want to pull.

## Choosing Your Destination

For pulling **selected scripts**, you select your destination in selecting your source, because you are essentially updating scripts that already exist.

When you're pulling **directories**, things are (once again) a little different. Your destination is either the one Instance you have selected in Studio Explorer, or `Workspace` if it has none. If you have more than one Instance selected, the operation will not go through. If the destination is top-level, then the contents of folders that have the same names as services like `Workspace` and `Lighting` will be autonomously parented to those Services.

## Commencing the Pull

Once you've selected your source and destination properly, all that's left to do is hit the magic button.

For pulling **selected**, that button is the "down arrow" in the Menu.

For pulling **directories**, that button is the "cloud + down arrow" in the Repository Viewer.

If you are having problems, look into the steps described in <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="troubleshooting">Troubleshooting</button>.
