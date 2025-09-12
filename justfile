runtime_default_dir := "$HOME/.local/share/helix/runtime"
# Leave out the dir component "bin" folder at the end
# Cargo creates its own bin folder there
bin_default_dir := "$HOME/.local"

make_release runtime_dir=runtime_default_dir bin_dir=bin_default_dir:
    just build_grammar {{runtime_dir}}
    just build_release {{bin_dir}}
    echo 'Make sure you export your "HELIX_RUNTIME" to {{runtime_dir}}'

build_grammar runtime_dir=runtime_default_dir:
    cargo run --package=helix-loader --bin=hx-loader
    mkdir -p {{runtime_dir}}
    rsync --delete-after -r ./runtime/ "{{runtime_dir}}/bin" 

build_release bin_dir=bin_default_dir:
    # Taken from: https://docs.helix-editor.com/building-from-source.html
    mkdir -p {{bin_dir}}
    cargo install \
       --profile opt \
       --config 'build.rustflags="-C target-cpu=native"' \
       --path helix-term \
       --root {{bin_dir}} \
       --locked
