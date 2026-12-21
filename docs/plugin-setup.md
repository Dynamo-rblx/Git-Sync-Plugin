## Before We Start

This guide also assumes you:

- Have created a Roblox place

- Have at least 1 script in your place

To use this plugin, you need to have an account on GitHub. If you don't, then make one.

<a href="https://docs.github.com/en/account-and-profile/how-tos/account-management/creating-an-account-on-github" target="_blank" rel="noopener noreferrer">Here</a></b> is the link to GitHub's own page on that.

You'll also want to have the plugin installed. You can do that <b><a href="https://create.roblox.com/store/asset/138677233030370/GitSync" target="_blank" rel="noopener noreferrer">here</a></b>.

You'll want to ensure the plugin is enabled for your particular place. If it's not, toggle it in Studio's "Plugins" menu.

Make sure to allow the plugin its requested capabilities.                              

<!-- STEPS
    Assuming you have:
    >> Created a Roblox place
    >> Created a GitHub Account
    >> Installed the plugin
    >> Created at least 1 script in your place

    (1) - Create a classic token with public_repo/repo permissions and paste it into the Menu window's middle textbox

    (2) - Copy the username/repository-name part of your target repository and paste it into the Menu window's top textbox

    (3) - Customize config options ("Print Output")

    (4) -  Verify that the plugin is connected (Load branch list and/or repository viewer)
 -->

## Obtaining a Token

GitSync uses GitHub's classic tokens. Essentially they are a way to allow external apps to interact with your GitHub account on a specified level. We don't need to go into detail on what they do.

In this case, we want the token to have either `repo` (includes private repository access) or `public_repo` (public repositories only) capabilities.

To create a token, sign in to [GitHub](https://github.com), click on your profile picture, and select "Settings" from the dropdown.

At the bottom of the settings sidebar, there is the "Developer Settings" button. Click on it.

From there, click the "Personal access tokens" dropdown and start creating a token by clicking "tokens (classic)" and clicking "Generate new token." Choose the classic option again from there.

> The expiration date for your token can be whatever you'd like.
>
> Shorter is usually safer, because it's less likely to do harm if it falls into the wrong hands. On the topic of safety, make sure to keep your token private, even when reporting bugs: if one bad actor gets a hold of an active token, it might be wraps.
>
> When your token expires, you will need to create a new one and replace it in the plugin for the plugin to remain functional. 

Regarding capabilities, check off `repo` or `public_repo`. As a reminder:

- `repo` includes private repository access

- `public_repo` covers public repositories only

After this configuration, you can finish creating the token. You can only see your token once, so copy it.

Once you've copied your token, open the plugin's Menu window in Studio and paste it in the middle text-box. Also known as the one that says "token" somewhere on it.

The field is replaced with stars after you enter it, so don't stress too much here about confidentiality. Clicking the text-box will let you edit your input just fine.

Done? Wonderful.

## Adding the Repository

Above the token text-box, there is a textbox for your repository information.

If you go to the webpage of the repository you want to connect, it will say something like `https://github.com/username/repository-name`.

The `username/repository-name` is what we need. Copy it and paste it into the repository text-box.

The same logic from the token box applies here regarding masked input for confidentiality.

## Plugin Configuration

GitSync is just bursting at the seams with customizability. It has a whopping <b>1</b> setting!

That's right! One whole setting!

It's called "Print Output," and it's toggleable.

When this setting is "off," the plugin prints errors only.

## Final Checks

Once you believe you're set, you've got a few ways to verify:

- You can open the repository viewer by clicking the folder-looking button in the Menu window. If your repository contents load, you're ok.

- You can use the "load branches" button in the config window. If your repositories branches load in the window, you're all good!

If one of these tests fails, try the methods in <button class="nav-guide" style="color: var(--theme-accent);" data-highlight-pages="troubleshooting">Troubleshooting</button>.

This setup is stored safely within Roblox, and your inputs persist across sessions.