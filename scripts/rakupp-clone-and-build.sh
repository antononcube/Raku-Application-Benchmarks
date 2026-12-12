if [ ! -d "$HOME/rakupp" ]; then
    git clone https://github.com/ash/rakupp.git "$HOME/rakupp"
else
    cd "$HOME/rakupp"
    git pull
fi

cd "$HOME/rakupp"
rm -Rf ./build; cmake -B build -DCMAKE_BUILD_TYPE=Release -DRAKUPP_BUILD_SHARED=ON; cmake --build build -j; cmake --install build --prefix ~/.local
