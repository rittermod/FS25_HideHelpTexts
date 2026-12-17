[![Download Latest Release](https://img.shields.io/badge/Download-Latest_Release-orange?style=for-the-badge&logo=github)](https://github.com/rittermod/FS25_HideHelpTexts/releases/latest/download/FS25_HideHelpTexts.zip)

# Hide Help Texts

Declutter your HUD: hide the help texts you don't need, so the ones you want are easier to see.

When the game and your mods all add their own help texts, the HUD gets crowded fast. Do you really need a reminder that F turns on the flashlight, or that there is a key to show Courseplay's debug channels?
Press Right Shift + H to open a list of the help texts the game has shown you, and switch off the ones you don't want.

## Features

- Switch each HUD help text on or off, one by one
- The list fills itself as you play: each help text joins it the first time the game shows it
- View the help texts shown right now, with their keys, or every help text found so far
- Open the list with Right Shift + H, or set your own key in the game's controls settings
- Console commands: hhtList lists the help texts, hhtToggle switches one on or off
- Your choices are saved on your computer and apply in every savegame
- Multiplayer support: each player hides their own help texts

## Changelog

See [CHANGELOG.md](CHANGELOG.md)

## Console Commands

The commands run in the game's developer console, which is off until you turn it on in the game's `game.xml`.

| Command | Description |
|---------|-------------|
| `hhtList` | Lists every help text found so far, with its identifier and whether it is visible or hidden |
| `hhtToggle <identifier>` | Switches one help text between visible and hidden, and saves at once |

## Settings File

Your choices are saved in `modSettings/FS25_HideHelpTexts/settings.xml`, usually here:

```
Windows: %USERPROFILE%\Documents\My Games\FarmingSimulator2025\modSettings\FS25_HideHelpTexts\settings.xml
macOS: ~/Library/Application Support/FarmingSimulator2025/modSettings/FS25_HideHelpTexts/settings.xml
```

Each help text is one line:

```xml
<?xml version="1.0" encoding="utf-8" standalone="no"?>
<hideHelpTexts>
    <helpText identifier="TOGGLE_LIGHTS" hidden="true" displayNamePositive="Toggle light" displayNameNegative=""/>
</hideHelpTexts>
```

You can edit the file by hand: set `hidden="true"` to hide a help text. Edit it while no savegame is loaded, because the mod rewrites the file while you play.
