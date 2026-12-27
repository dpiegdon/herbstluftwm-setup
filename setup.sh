#!/bin/bash -xe

echo "make sure you installed packages:"
echo " - build-essential"
echo " - cmake"
echo " - pkg-config"
echo " - xorg-dev"
echo " - libharfbuzz-dev"
echo " - asciidoc"
echo " - stterm"
echo " - polybar"
echo " - suckless-tools (for dmenu_run)"
echo " - python3-xlib (for displace)"
echo " - x11-xserver-utils (xrandr, xset, xrdb)"
echo " - i3lock"
echo "optional:"
echo " - xinput (for hid-setup)"
echo " - dbus-x11"
echo " - tmux"
echo " - xclip, qrencode, feh (for paste_to_qrcode)"
echo " - gnome-screenshot"
echo " - alsa-utils, pavucontrol, qpwgraph"
echo " - picom hsetroot"
echo " - fonts-dejavu-core, fonts-monoid, fonts-noto-color-emoji"
echo " - in PATH: dirtymem, ledger_today (polybar), backlightctl"

# all paths below are relative to this repository
cd "$(dirname "$(readlink -f "$0")")"

git submodule update --init --recursive
git submodule foreach git clean -dfx
git submodule foreach git reset HEAD --hard

pushd herbstluftwm
rm -Rf build
mkdir build
cd build
cmake ..
make -j"$(nproc)"
popd

pushd st
make
strip st
popd

rm -rf "$HOME/.config/herbstluftwm"
mkdir -p "$HOME/.config/herbstluftwm"
ln -s "$(pwd)/config/autostart" "$HOME/.config/herbstluftwm/autostart"

rm -rf "$HOME/.config/polybar"
mkdir -p "$HOME/.config/polybar"
ln -s "$(pwd)/config/polybar.ini" "$HOME/.config/polybar/config.ini"

mkdir -p "$HOME/bin"
for BINARY in "$(pwd)"/bin/*; do
	NAME=$(basename "$BINARY")
	TARGET="$HOME/bin/$NAME"
	rm -f "$TARGET"
	ln -s "$BINARY" "$TARGET"
done;

for L in ~/.xsession ~/.xinitrc; do
	rm -f "$L"
	ln -s "$(pwd)/config/xsession" "$L"
done;
