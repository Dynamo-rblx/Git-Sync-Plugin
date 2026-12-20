
<!-- STEPS
    Assuming you have:
    >> Set up the plugin in your desired Roblox place

    (1) - How to select scripts to push

    (2) - How to select branch to push to

    (3) - How GitSync assigns/handles filepaths

    (4) - How to push your selected code
 -->

## A Quick Note

I'm assuming you've already set up your plugin, have your desired repository set, and have your desired Roblox place open.

If this is not true of you, work through the steps described in <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="plugin-setup">Plugin Setup</button>.

If you have questions on what pushing even is, read up on it on the <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="workflow">Workflow</button> page.

## Selecting Scripts to Push

If your plugin is set up correctly, scripts that you select in Roblox's `Explorer` widget should appear in the plugin's Menu window.

Further, if a descendant of a selected Instance is a script, that will be selected by the plugin as well.

`Script`, `LocalScript`, and `ModuleScript` Instances are what the plugin tracks. Selecting another Instance like a `Model` will include its descendants who fit into one of these 3 aforementioned class categories, but otherwise the data will be almost completely omitted (used only to maintain structure).

## Selecting a Branch to Push to

Open the plugin's Config window. There should be a list displayed of the branches living in your desired repository. If not, click the "load branches" button.

Click on the text that matches the branch you want to push to, and your current target branch (displayed in the text-box near the top of the config window) should switch.

## How GitSync Handles Filepaths

Primarily, GitSync use an attribute, `GitSyncPath`, that is assigned to every script that is included in one of the plugin's pull operations. The attribute preserves the remote destination of imported scripts for pushing in case the Instance gets moved in Studio.

When that attribute isn't present, the plugin falls back to the Roblox Studio hierarchy, and files are stored as `SERVICE_ANCESTOR/PATH_TO_MY_SCRIPT.lua`.

Script or not, Instances that are ancestors of the target script are stored as directories in GitHub. So pushing a `ModuleScript` with a `Script` child and `Workspace` parent would be structured in the target repository as these files:
- `Workspace > ModuleScript_Name.lua`
- `Workspace > ModuleScript_Name > Script_Name.lua`

There is another attribute, called `GitSyncRepository`

<!-- Explain that GitSyncPath preserves an imported script's remote destination, including after the instance moves within Studio. -->

<!-- Explain the fallback for scripts without a saved path: their Studio hierarchy plus .lua, such as ServerScriptService/Main.lua. -->

<!-- Explain that scripts linked through GitSyncRepository to a different repository are skipped. Link to Troubleshooting for inspecting or deliberately changing these attributes. -->

## Push and Confirm

<!-- Walk through clicking Push Selected, reviewing the confirmation, and checking the result in Output or on GitHub. Explain that an existing remote file at the destination can be overwritten. -->

<!-- Describe the commit behavior actually shipped: the currently uploaded implementation creates a separate commit for each script. Update this description if batch pushing is implemented before release. -->

## Script Source and Metadata

<!-- Explain that pushing reads the current source from Studio's script editor. Cover the ScriptType and RunContext metadata GitSync adds to remote source files and uses when pulling. -->

<!-- Link to Pulling for the reverse operation and Troubleshooting for failed pushes. -->