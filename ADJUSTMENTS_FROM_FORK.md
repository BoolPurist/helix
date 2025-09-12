## Adjustment of this fork

## 0.1.0v based on helix 25.07.1

### Changed
1. Removed loading local helix configuration files from `.helix` file for now
Taken from BSD this [patch](https://github.com/openbsd/ports/blob/master/editors/helix/patches/patch-helix-term_src_config_rs)
and that [patch](https://github.com/openbsd/ports/blob/master/editors/helix/patches/patch-helix-loader_src_config_rs)  
2. Added global autostart of LSP servers.
Source: https://github.com/helix-editor/helix/pull/12085
3. Added justfile for building own fork as release version and building current grammars
Source: https://docs.helix-editor.com/building-from-source.html?highlight=release#building-from-source

## TODO

- Add autostart option for starting LSP sever in language toml file. Should be false by default 
- Add lsp-start. Starts LPS if not running yet
- Make local configuration files loadable by workspace feature

## Eternal TODO

- For every release merge the upstream and keep mentioned features above in tact.
