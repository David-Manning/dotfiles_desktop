## Installation on Fedora

The files are set up in `~/repos/dotfiles_desktop/config`

### Install GitHub CLI

Everything is saved and linked to GitHub.

Install gh (GitHub client):

```bash
sudo dnf install gh -y
```

Run this to create auth tokens (it will automatically open a browser to authenticate):
```bash
gh auth login --hostname github.com --git-protocol ssh --web --skip-ssh-key
```

Install gh milestone extension:

```bash
gh extension install valeriobelli/gh-milestone
```

### Set up Git

Create an ssh key for Github:

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
[ -f ~/.ssh/github_david_manning ] || ssh-keygen -t ed25519 -C "$(hostname)" -f ~/.ssh/github_david_manning
```

Print the **public** key:
```bash
cat ~/.ssh/github_david_manning.pub
```

Upload the **public** key to Github.
Go to https://github.com/settings/keys and click New SSH Key.
Pick a suitable title, add the key as an Authentication Key.

### Install dotfiles

Create the repos and software directories and clone the repo:
```bash
mkdir -p ~/software
mkdir -p ~/repos
git clone https://github.com/David-Manning/dotfiles_desktop ~/repos/dotfiles_desktop
```

Run the bootstrap script:

```
cd ~/repos/dotfiles_desktop
./bootstrap.sh
```

### Make zsh the default

The bootstrap installs zsh but does not make it the login shell, because that asks for a password. Once the bootstrap has finished, run this and then log out and back in:

```bash
chsh -s /usr/bin/zsh
```

### Install Julia

The Julia script is not called by the bootstrap. Run it by hand from `scripts/bootstrap/languages/` if needed.

### Install Printer

This sets up the Brother HL-L3230CDW. First check the printer is visible on the network:

```bash
sudo lpinfo -v | grep HL-L3230CDW
```

If it is listed, install the Brother driver (this provides the PPD used below):

```bash
curl -fsSL https://download.brother.com/welcome/dlf103944/hll3230cdwpdrv-1.0.2-0.i386.rpm -o /tmp/hll3230cdwpdrv-1.0.2-0.i386.rpm
sudo dnf install -y /tmp/hll3230cdwpdrv-1.0.2-0.i386.rpm
rm -f /tmp/hll3230cdwpdrv-1.0.2-0.i386.rpm
```

Add the printer with A4 paper and two-sided printing, then make it the default:

```bash
sudo lpadmin -p HLL3230CDW \
    -E \
    -v "ipp://Brother%20HL-L3230CDW%20series._ipp._tcp.local/" \
    -m "Brother/brother_hll3230cdw_printer_en.ppd" \
    -o media=a4 \
    -o sides=two-sided-long-edge
sudo lpoptions -d HLL3230CDW
```

### Install Firefox
1. Open `about:profiles` in Firefox. Find the profile marked "This is the profile in use" and copy its Root Directory.
2. Close Firefox.
3. Link `user.js` into that folder, replacing `<root directory>` with the path you copied:

```sh
ln -s ~/repos/dotfiles_desktop/config/firefox/user.js <root directory>/user.js
```

