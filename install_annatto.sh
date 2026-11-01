cargo_exists=$(cargo)
[[ ! $(cargo_exists) -eq 0 ]] && echo "Please install cargo. We recommend using rustup." && exit 1
cd tools
[ -d annatto ] && rm -rf annatto
git clone https://github.com/korpling/annatto.git
cd annatto
cargo build --release
cp target/release/annatto ../../
cd ../..
rm -rf tools/annatto
