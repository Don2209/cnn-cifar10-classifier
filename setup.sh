#!/bin/bash
# CNN Project Setup Script
# This script automates the virtual environment creation and package installation

echo "======================================"
echo "CNN CIFAR-10 Project Setup"
echo "======================================"
echo ""

# Color codes for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${BLUE}Project Directory: ${SCRIPT_DIR}${NC}"
echo ""

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo -e "${YELLOW}Error: Python 3 is not installed${NC}"
    echo "Please install Python 3.8 or higher and try again"
    exit 1
fi

PYTHON_VERSION=$(python3 --version)
echo -e "${GREEN}✓ Found ${PYTHON_VERSION}${NC}"
echo ""

# Step 1: Create virtual environment
echo -e "${BLUE}Step 1: Creating virtual environment...${NC}"
if [ -d "${SCRIPT_DIR}/cnn_env" ]; then
    echo -e "${YELLOW}Virtual environment already exists. Skipping creation.${NC}"
else
    python3 -m venv "${SCRIPT_DIR}/cnn_env"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ Virtual environment created${NC}"
    else
        echo -e "${YELLOW}Error creating virtual environment${NC}"
        exit 1
    fi
fi
echo ""

# Step 2: Activate virtual environment
echo -e "${BLUE}Step 2: Activating virtual environment...${NC}"
source "${SCRIPT_DIR}/cnn_env/bin/activate"
echo -e "${GREEN}✓ Virtual environment activated${NC}"
echo ""

# Step 3: Upgrade pip
echo -e "${BLUE}Step 3: Upgrading pip...${NC}"
pip install --upgrade pip --quiet
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Pip upgraded${NC}"
else
    echo -e "${YELLOW}Warning: Failed to upgrade pip${NC}"
fi
echo ""

# Step 4: Install requirements
echo -e "${BLUE}Step 4: Installing required packages...${NC}"
echo "This may take 5-10 minutes depending on your internet speed..."
echo ""

if [ -f "${SCRIPT_DIR}/requirements.txt" ]; then
    pip install -r "${SCRIPT_DIR}/requirements.txt"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ All packages installed successfully${NC}"
    else
        echo -e "${YELLOW}Error installing packages${NC}"
        exit 1
    fi
else
    echo -e "${YELLOW}requirements.txt not found${NC}"
    exit 1
fi
echo ""

# Step 5: Verify installation
echo -e "${BLUE}Step 5: Verifying installation...${NC}"
pip list | grep -E "tensorflow|numpy|matplotlib|seaborn|scikit-learn" > /dev/null
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ All required packages verified${NC}"
else
    echo -e "${YELLOW}Warning: Some packages may not be installed${NC}"
fi
echo ""

# Summary
echo "======================================"
echo -e "${GREEN}Setup Complete!${NC}"
echo "======================================"
echo ""
echo "To activate the virtual environment in the future:"
echo "  source cnn_env/bin/activate"
echo ""
echo "To start the Jupyter notebook:"
echo "  jupyter notebook CNN_Image_Classification.ipynb"
echo ""
echo "To deactivate the environment when done:"
echo "  deactivate"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "1. Activate the environment: source cnn_env/bin/activate"
echo "2. Start Jupyter: jupyter notebook CNN_Image_Classification.ipynb"
echo "3. Run all cells: Kernel → Restart & Run All"
echo ""
