# Read the value of ID from /etc/os-release
source /etc/os-release

# Check if ID contains "centos" or "ubuntu"
if [[ "$ID" == "centos" ]]; then
    echo "Running on CentOS"
elif [[ "$ID" == "ubuntu" ]]; then
    echo "Running on Ubuntu"
    # Install dependencies for Ubuntu
    sudo apt update && sudo apt install -y curl git
else
    echo "Unknown distribution"
fi

# git config
echo "git config"
cp ../shared/.gitconfig ~/.gitconfig

# Configure docker-engine
# Setup docker-engine
curl -fsSL https://get.docker.com | sh
# Add the current user to the docker group
sudo usermod -aG docker $USER
# Install docker-compose
compose_version=$(curl -s https://api.github.com/repos/docker/compose/releases/latest | grep 'tag_name' | cut -d\" -f4)
sudo curl -L "https://github.com/docker/compose/releases/download/${compose_version}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Configure for proxy server
# install 3x-ui to configure the proxy service easily, for more information, visit: https://github.com/MHSanaei/3x-ui
# download the install script with curl
curl -Lso 3x-ui.sh https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh
# configure the 3x-ui
sudo bash 3x-ui.sh v3.6.0
