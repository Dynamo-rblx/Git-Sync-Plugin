
<!-- STEPS
    Assuming you have:
    >> Set up the plugin in your desired Roblox place

    (1) - How to select scripts to push

    (2) - How to select branch to push to

    (3) - How GitSync assigns/handles filepaths

    (4) - How to push your selected code
 -->

## Before We Start

I'm assuming you've already set up your plugin, have your desired repository set, and have your desired Roblox place open.

If this is not true of you, work through the steps described in <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="plugin-setup">Plugin Setup</button>.

If you have questions on what pushing even is, read up on it on the <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="workflow">Workflow</button> page.

## Selecting Scripts to Push

If your plugin is set up correctly, scripts that you select in Roblox's `Explorer` widget should appear in the plugin's Menu window.

Further, if a descendant of a selected Instance is a script, that will be selected by the plugin as well.

`Script`, `LocalScript`, and `ModuleScript` Instances are what the plugin tracks. Selecting another Instance like a `Model` will include its descendants who fit into one of these 3 aforementioned class categories, but otherwise the data will be almost completely omitted (used only to maintain structure).

## Selecting a Branch to Push To

Open the plugin's Config window. There should be a list displayed of the branches living in your desired repository. If not, click the "load branches" button.

Click on the text that matches the branch you want to push to, and your current target branch (displayed in the text-box near the top of the config window) should switch.

## Filepaths and Metadata

Primarily, GitSync use an attribute, `GitSyncPath`, that is assigned to every script that is included in one of the plugin's pull operations. The attribute preserves the remote destination of imported scripts for pushing and pulling in case the Instance gets moved in Studio.

When that attribute isn't present, the plugin falls back to the Roblox Studio hierarchy, and files are stored as `SERVICE_ANCESTOR/PATH_TO_MY_SCRIPT.lua`.

Script or not, Instances that are ancestors of the target script are stored as directories in GitHub. So pushing a `ModuleScript` with a `Script` child and `Workspace` parent would be structured in the target repository as these files:
- `Workspace > ModuleScript_Name.lua`
- `Workspace > ModuleScript_Name > Script_Name.lua`

There is another attribute, called `GitSyncRepository`, that is also assigned to scripts. This attribute tracks what repository the script belongs to. Scripts that belong to different repositories than the target repository are skipped during pushing.

For pushing, the plugin gets the current source of each script from Studio's script editor. It also uses metadata in the form of comments at the top of the file that track the script class and the run context. (`-- @ScriptType: CLASSNAME` and `-- @RunContext: RUN_CONTEXT_NUMBER`). These tags get removed automatically on import to Studio.

## Pushing the Code

To push scripts, you need to open the Menu window. The "up arrow" button is the push button, but before you click it you need to select scripts.

As described earlier in the "Selecting Scripts to Push" section, you can choose Scripts, ModuleScripts, and LocalScripts by selecting them directly or selecting their ancestors in the Roblox Studio Explorer widget. Your currently selected scripts should appear in the Menu window.

Once you're satisfied, click the push button and click "confirm."

GitSync does batch pushing, and it either uploads or updates/overwrites files in the remote repository. The operation is immediately reversible via `git revert <your-commit-hash>` if it comes down to it.

If you have issues, check out <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="troubleshooting">Troubleshooting</button>.