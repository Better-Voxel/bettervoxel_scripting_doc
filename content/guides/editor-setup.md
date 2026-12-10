# Editor setup

Full IDE support — typed autocomplete plus hover documentation for every
class and member — comes from two generated files: the Luau definitions
([`bettervoxel.d.luau`](bettervoxel.d.luau)) and the documentation
database ([`bettervoxel-docs.json`](bettervoxel-docs.json)).

## VS Code (luau-lsp)

Install the `luau-lsp` extension (JohnnyMorganz.luau-lsp), then add to
your `settings.json` — the platform switch keeps Roblox's built-in
types from clashing with the engine's, and the docs file only binds
when the definitions register under the same `@bettervoxel` package name:

```json
{
"luau-lsp.platform.type": "standard",
"luau-lsp.types.definitionFiles": {
"@bettervoxel": "path/to/bettervoxel.d.luau"
},
"luau-lsp.types.documentationFiles": ["path/to/bettervoxel-docs.json"]
}

```

Both settings also accept URLs — the published site serves the current
files (cached about a day; run "Luau: Redownload API Types" to
refresh):

```json
{
"luau-lsp.platform.type": "standard",
"luau-lsp.types.definitionFiles": {
"@bettervoxel": "https://better-voxel.github.io/bettervoxel_scripting_doc/bettervoxel.d.luau"
},
"luau-lsp.types.documentationFiles": ["https://better-voxel.github.io/bettervoxel_scripting_doc/bettervoxel-docs.json"]
}

```

Each model the engine publishes is also served at a path of its own,
named by the model's stamp — the sixteen hexadecimal digits of the
definitions file's `-- model_stamp: ...` line, at its head — so a
project can stay on the model it was made with:

```json
{
"luau-lsp.platform.type": "standard",
"luau-lsp.types.definitionFiles": {
"@bettervoxel": "https://better-voxel.github.io/bettervoxel_scripting_doc/model/<stamp>/bettervoxel.d.luau"
},
"luau-lsp.types.documentationFiles": ["https://better-voxel.github.io/bettervoxel_scripting_doc/model/<stamp>/bettervoxel-docs.json"]
}

```

The site keeps the newest models only: an older model's path stops
answering, and the settings then name the current files above or a
newer model's.

## Command line

```sh
luau-lsp analyze --definitions=@bettervoxel=bettervoxel.d.luau your_scripts/
```

(`analyze` type-checks only — the documentation database is a hover and
signature-help surface, consumed by the language server.)
