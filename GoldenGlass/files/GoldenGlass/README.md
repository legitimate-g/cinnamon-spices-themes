# GoldenGlass

![GoldenGlass Preview](thumbnail.png)

A smoked-glass, rounded-corner fork of the **CBlack** theme for Linux Mint (Cinnamon, GTK3, and GTK4/Libadwaita).

## Features
* Unified `rgba(20, 20, 20, 0.5)` smoked-glass panels, menus, notifications, and OSDs.
* Auto-resizing center bottom dock layout (`#panelCenter`).
* `16px` rounded popups, dialogs, and switcher bars across Cinnamon, GTK3, and GTK4.
* Preserves your existing icon and cursor themes.

## Recommended Extensions
For the intended frosted-glass and rounded-window look, install these two extensions from **System Settings > Extensions > Download**:
1. **Blur Cinnamon**
2. **Rounded Corners** *(Set the corner radius to **16px** in the extension's settings for optimal alignment with the theme) .*

## Known issue: workspace corners stick out
In the workspace switcher (Expo), the square corners of each workspace stick out past the theme's rounded frame. A theme can't fix this, because Cinnamon can only clip to rectangles.

[**Rounded Expo**](https://github.com/legitimate-g/RoundedExpo) is an optional extension that fixes it by rounding the workspaces to match the frame. It's made for Cinnamon 6.6, and the theme works fine without it. Installing GoldenGlass from **System Settings > Themes** doesn't include it, so get it from the [GoldenGlass repository](https://github.com/legitimate-g/GoldenGlass), which includes a copy:

* **With the installer:** run `bash install.sh` and answer `y` when it offers Rounded Expo, or run `bash install.sh --rounded-expo`.
* **By hand:** copy the `RoundedExpo@legit` folder into `~/.local/share/cinnamon/extensions/`, then enable **Rounded Expo** in **System Settings > Extensions**.

## Installation

### Automatic installation (recommended)

Open a terminal and run:

```bash
git clone https://github.com/legitimate-g/GoldenGlass.git
cd GoldenGlass
bash install.sh
```

The installer copies the complete theme into `~/.themes/GoldenGlass/` and installs the GTK4/Libadwaita stylesheet and its required assets into `~/.config/gtk-4.0/`.

If an existing GTK4 stylesheet is present, it is backed up before being replaced.

The installer also asks whether to add the optional Rounded Expo extension. The default is no.

After installation, open **System Settings > Themes** and select **GoldenGlass** under **Desktop** and **Applications**.

Close and reopen any GTK4 applications that were already running.

### Manual installation

If the installer cannot run, open a terminal in the cloned or extracted GoldenGlass directory and run:

```bash
mkdir -p ~/.themes/GoldenGlass
cp -a cinnamon gtk-2.0 gtk-3.0 gtk-4.0 metacity-1 xfwm4 index.theme ~/.themes/GoldenGlass/
```

Install GTK4 separately:

```bash
mkdir -p ~/.config/gtk-4.0

if [ -f ~/.config/gtk-4.0/gtk.css ]; then
    cp -a ~/.config/gtk-4.0/gtk.css \
      ~/.config/gtk-4.0/gtk.css.backup-$(date +%Y%m%d-%H%M%S)
fi

cp -a gtk-4.0/. ~/.config/gtk-4.0/
```

Then select **GoldenGlass** in **System Settings > Themes** under **Desktop** and **Applications**.

### Recommended extensions

For the intended frosted-glass and rounded-window appearance, install **Blur Cinnamon** and **Rounded Corners** from **System Settings > Extensions > Download**. Set the Rounded Corners radius to **16px**.
## Usage & Setup (recommended)
1. Place all applets except menu & grouped window list in top bar.
2. Place menu & grouped window list in **center** *(green)* area of bottom panel.
3. Set the bottom panel visibility to **Intelligently hide panel** (or **Auto-hide**) in Panel Settings and set the panel height to max.
4. Install **Blur Cinnamon** & **Rounded Corners**, adjust rounding to 16px and blurring as needed.
5. Tweak or modify included GTK 4 & 3 CSS files as needed to your preferences!

## Credits
Forked from **CBlack** (licensed under the original author's terms; see `LICENSE`/`COPYING`).


