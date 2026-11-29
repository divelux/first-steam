# First Steam

A short interactive story about your first visit to a public sauna.

**Play online:** https://divelux.github.io/first-steam/

It is a dark November evening. You have a note from a friend that says "Shower. Towel. Ask. Drink. Cool off. Don't be weird." and a key on a stretchy wristband. Choose Helsinki or Duluth, Minnesota, meet Aila (thirty years of Thursdays and a grey felt hat), and find out what kind of first-timer you are.

- About 15 minutes for one playthrough, five endings
- Choices only, no typing; keys 1–9 pick a choice
- Progress and found endings are saved in your browser (localStorage)
- IFDB: https://ifdb.org/viewgame?id=85gxyybfmqzo9rve
- One self-contained HTML file, works offline (web fonts are optional)

The story is about manners more than heat: shower first, sit on a towel, close the door, keep your voice down, ask before you throw water on the stones, drink water, cool off, and leave while it still feels good. The people and places are made up. It is a story, not health advice.

## Source

- `src/first-steam.ink` — the story, written in [Ink](https://www.inklestudios.com/ink/) by inkle
- `src/template.html` — the small player (no framework)
- `lib/ink.js` — inkjs runtime (MIT)
- `build.sh` — compiles the Ink source with `inkjs/full` and packs `index.html`
- `test/walk.js` — 20,000 random playthroughs: checks that every ending is reachable, that every choice gets taken and that no path dead-ends

```
npm install inkjs
./build.sh
```

## License

Story text CC BY 4.0, code MIT. © 2026 DIVELUX Inc. Written by Vasyl Korobkin.

DIVELUX is a small family company in Irvine, California that makes wool sauna hats. More free sauna tools: https://diveluxsaunahat.com/pages/sauna-tools
