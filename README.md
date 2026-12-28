<div align="center">

# BathynomOS Boxes

**One home for the creatures you caught, across your games.**

[Build](#build) · [How it works](docs/protocol.md)

<p><img src="docs/images/boxes.png" width="860" alt="Two panels side by side, the player's own boxes on the left and those of a game on the right, with the details of the selected creature below"></p>

</div>

Some games let you collect hundreds of creatures, which then stay behind in an old save. Boxes reads the saves of twelve of these games, or pairs of games, over five generations, gives you boxes of your own, and moves creatures between them and your games.

It is made for [BathynomOS](https://github.com/bathynomos/bathynomos), which turns a PC into a game console, and also runs without it on a 64-bit Linux PC, in English and French. A controller is enough for everything, and it never needs a network.

> [!IMPORTANT]
> Boxes is in development, with nothing to download yet: you can [build it from source](#build). It has only read saves made for its tests so far, so keep a copy of yours.

## What it does

- **Move creatures between games.** Generations 3 to 5 exchange theirs with each other, even towards an older game that has the species. Generations 1 and 2 do too, but not with the later ones.
- **Nothing is lost on the way.** Moves and items that a game does not have wait in your boxes until the creature comes back.
- **Careful with your saves.** You see what changes before anything is written, and each save is copied first.
- **Find anyone.** Filter, sort and name all your boxes.
- **Evolve without a trade** those that need one.
- **Check a creature,** to see whether a real game could have produced it.
- **Change a creature,** once you have turned that on in the settings.

<p><img src="docs/images/changes.png" alt="The page shown before saving: the list of the creatures that move, where each one goes and what goes with it"></p>

## Build

It needs Rust, Qt 6.8 with its Linguist tools, clang, the development files of libudev and OpenGL, and the .NET SDK that [global.json](global.json) names.

```sh
dotnet publish family/src -r linux-x64 -o out
cargo run -- --family out/bathynomos-boxes-family
```

The first time, it asks for the folder of your saves. Put your games in the same folder to see pictures of the creatures: they are read from your games, and none come with Boxes. Without them, creatures show by name.

[How the parts fit together](docs/protocol.md) and the [decision records](docs/adr) explain the code. Before changing it, read the [working rules](AGENTS.md).

## Licence

Boxes is free software under the [GPL-3.0-or-later](LICENSE). Third-party parts keep their own licences, recorded in [REUSE.toml](REUSE.toml). It reads and writes saves with [PKHeX.Core](https://github.com/kwsch/PKHeX), under the GPL-3.0.

It is an independent project, not affiliated with any game maker. It comes without games, saves or pictures from them. The captures show saves made up for them. Product names belong to their owners.
