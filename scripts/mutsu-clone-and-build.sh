if [ ! -d "$HOME/mutsu" ]; then
    git clone https://github.com/tokuhirom/mutsu.git "$HOME/mutsu"
else
    cd "$HOME/mutsu"
    git pull
fi

cargo build --release
cp ./target/release/mutsu "$HOME/.local/share/mise/installs/github-tokuhirom-mutsu/latest/bin/mutsu"
cp ./target/release/mzef "$HOME/.local/share/mise/installs/github-tokuhirom-mutsu/latest/bin/mzef"