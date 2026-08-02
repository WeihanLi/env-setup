echo "Installing xcode-stuff"
xcode-select --install

if test ! $(which brew); then
  echo "Installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)";
fi

# Update homebrew recipes
# echo "Updating homebrew..."
# brew update

$PSPROFILE = "~/.config/powershell/Microsoft.PowerShell_profile.ps1"
cp ../shared/pwsh-profile.ps1 $PSPROFILE

echo "Installing Git..."
brew install git

echo "Git config"
cp ../shared/.gitconfig ~/.gitconfig

# dotnet sdk, https://github.com/isen-ng/homebrew-dotnet-sdk-versions
brew tap isen-ng/dotnet-sdk-versions
brew install --cask dotnet-sdk8
brew install --cask dotnet-sdk10

# install volta to manage node toolchain
curl https://get.volta.sh | bash

# freelens, k8s ui
brew install --cask freelens

# shell configure
# https://docs.lextudio.com/blog/powershell-on-macos/
echo "Install powershell"
brew install --cask powershell
# set powershell as default shell
# chsh -s /usr/local/microsoft/powershell/7/pwsh

# To use Homebrew in PowerShell, run the following in a PowerShell session:
# New-Item -Path (Split-Path -Parent -Path $PROFILE.CurrentUserAllHosts) -ItemType Directory -Force
# Add-Content -Path $PROFILE.CurrentUserAllHosts -Value '$(/opt/homebrew/bin/brew shellenv) | Invoke-Expression'

# ghostty terminal
echo "Install ghostty terminal"
brew install --cask ghostty

# terminal theme
echo "Install oh-my-posh"
brew install jandedobbeleer/oh-my-posh/oh-my-posh
# terminal font
brew install --cask font-meslo-lg-nerd-font

# container & k8s tools
brew install docker
brew install kubernetes-cli
brew install helm
