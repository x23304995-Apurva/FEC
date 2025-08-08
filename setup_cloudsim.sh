#!/bin/bash

echo "Starting CloudSim LoRaWAN Traffic Simulation Environment Setup..."

# Update system
sudo apt-get update && sudo apt-get upgrade -y

# Install Java (OpenJDK 8)
echo "Installing Java..."
sudo apt install openjdk-8-jdk -y

# Set JAVA_HOME and PATH
echo "⚙️ Setting Java environment variables..."
echo 'export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64' >> ~/.bashrc
echo 'export PATH=$JAVA_HOME/bin:$PATH' >> ~/.bashrc
source ~/.bashrc

# Install Git
echo "Installing Git..."
sudo apt install git -y

# Clone your GitHub repository (Replace with your actual repo URL)
echo "Cloning your CloudSim project from GitHub..."
git clone https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# Enter the project directory
cd YOUR_REPO_NAME

# Download and set up CloudSim if not included in your repo
echo "Downloading CloudSim 3.0.3..."
wget https://github.com/Cloudslab/cloudsim/archive/refs/tags/v3.0.3.zip
unzip v3.0.3.zip
mv cloudsim-3.0.3 cloudsim
rm v3.0.3.zip

# Move your simulation Java files into the CloudSim src directory
echo "Copying simulation files into CloudSim src directory..."
cp -r ./src/org/cloudbus/lorawan ~/cloudsim/src/org/cloudbus/

# Navigate to CloudSim src directory
cd ~/cloudsim/src

# Compile the simulation
echo "Compiling the simulation..."
javac -cp .:../jars/cloudsim-3.0.3.jar org/cloudbus/lorawan/MainRealisticSimulation.java

# Run the simulation
echo "🏁 Running the simulation..."
java -cp .:../jars/cloudsim-3.0.3.jar org.cloudbus.lorawan.MainRealisticSimulation

echo "Simulation complete!"

