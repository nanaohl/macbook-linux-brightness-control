# Brightness Control Script

A simple bash script to control screen brightness on Linux.

## Features

*   Provides a graphical slider to adjust brightness.
*   Allows setting brightness directly from the command line.
*   Easy to set up and use with a shell alias.

## Dependencies

This script relies on the following command-line tools:

*   `brightnessctl`: A tool to read and set screen brightness.
*   `zenity`: A tool for displaying GTK+ dialogs from the shell.

## Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/your-username/brightness-control.git
    cd brightness-control
    ```

2.  **Make the script executable:**
    ```bash
    chmod +x brightness_control.sh
    ```

3.  **Install dependencies:**
    *   **On Arch Linux:**
        ```bash
        sudo pacman -S brightnessctl zenity
        ```
    *   **On Debian/Ubuntu:**
        ```bash
        sudo apt-get install brightnessctl zenity
        ```

## Usage

### Graphical Slider

To use the graphical slider, run the script without any arguments:

```bash
./brightness_control.sh
```

This will open a `zenity` window with a slider to adjust the brightness.

### Command-line

To set the brightness directly, provide a percentage value as an argument:

```bash
./brightness_control.sh 80
```

This will set the brightness to 80%.

### Alias (Recommended)

For easier access, you can create an alias in your shell's configuration file (e.g., `~/.bashrc`, `~/.zshrc`).

1.  Add the following line to your configuration file, replacing `/home/nohl/Projects/brightness-control` with the actual path to the script:
    ```bash
    alias b='/home/nohl/Projects/brightness-control/brightness_control.sh'
    ```

2.  Reload your shell configuration:
    ```bash
    source ~/.bashrc
    ```

3.  Now you can use the `b` alias:
    ```bash
    b 50  # Set brightness to 50%
    b     # Show the graphical slider
    ```

## Autostart on Login

To run the script with the graphical slider automatically when you log in, you can add it to your desktop environment's autostart configuration.

For example, on Hyprland, you can add the following to your `~/.config/hypr/autostart.conf`:

```
exec-once = /home/nohl/Projects/brightness-control/brightness_control.sh
```
