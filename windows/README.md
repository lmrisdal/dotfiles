# Windows

My Windows machine, described in YAML and applied with
[vindu](https://github.com/lmrisdal/vindu). Vindu reads `vindu.yaml`, compares
it with the machine, and changes what differs: packages, programs, Windows
settings, tweaks and WSL.

## Usage

From this folder:

```powershell
vindu plan     # show what would change; changes nothing
vindu apply    # make the machine match the config
```

Both read `vindu.yaml` in the current folder. Use `-c <path>` to point
elsewhere. `apply` asks to run as administrator when a change needs it.

To start a new section from a machine's current state, use
`vindu export settings.<area>`. It prints YAML you can paste into a file.
