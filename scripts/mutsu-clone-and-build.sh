if [ ! -d "$HOME/mutsu" ]; then
    git clone https://github.com/tokuhirom/mutsu.git "$HOME/mutsu"
else
    cd "$HOME/mutsu"
    git pull
fi

cargo build --release
cp ./target/release/mutsu /Users/antonov/.local/share/mise/installs/github-tokuhirom-mutsu/latest/bin/mutsu
cp ./target/release/mzef /Users/antonov/.local/share/mise/installs/github-tokuhirom-mutsu/latest/bin/mzef