# Axe Prime Language Server

Completion, hover documentation, type checking and snippets for the [Axe Prime Lua API](https://lua.axeprimecs.com), version 2.

```lua
local group = ui.group("Watermark")
local enabled = group:toggle("Enabled", true)

events.render:set(function()
    if enabled.value then
        render.text(nil, vec2(20, 20), color("#8b83e2"), "hello " .. globals.user())
    end
end)
```

## Features

- **Completion** for every module, method, event and enum.
- **Hover documentation** with parameters, defaults, needed permissions and a link to the docs.
- **Typed callbacks.** In `events.create_move:set(function(cmd)`, the editor knows what `cmd` is.
- **Warnings** for wrong names and wrong argument types.
- **Snippets.** Type `axe` to see them.
- **Axe Prime: Open Lua API Docs** in the command palette.

## Getting started

1. Install the extension. It also installs [Lua](https://marketplace.visualstudio.com/items?itemName=sumneko.lua) by sumneko, which does the language work.
2. Open your scripts folder and a `.lua` file in it.

There is nothing to configure. The extension adds its API definitions to `Lua.workspace.library` in your user settings, and sets `Lua.runtime.version` to `LuaJIT` unless you have chosen a version yourself.

## Coming from version 1

Version 2.0 of this extension describes version 2 of the API. Old names such as `events.register` or `entities.get_local_pawn` are marked as unknown; the [migration page](https://lua.axeprimecs.com/guide/migration) lists what replaced them.

## Uninstalling

Remove the entry that ends in `/api` from `Lua.workspace.library` in your user settings.

## Problems

Something missing or wrong? [Open an issue](https://github.com/axeprimecs/axe-beta-lua-extension/issues) or tell us on Discord.
