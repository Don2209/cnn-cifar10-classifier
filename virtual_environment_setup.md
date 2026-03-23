# Virtual Environment Setup Guide

## What is a Virtual Environment?

A virtual environment is an isolated Python installation that allows you to install packages and dependencies for a specific project without affecting your system Python or other projects.

**Benefits:**
- Project isolation (different projects can use different versions)
- Clean system Python installation
- Easy reproducibility across different machines
- Simple cleanup (delete the folder)

## Creating and Activating Virtual Environment

### Step 1: Navigate to Project Directory

```bash
cd /home/don/Documents/assignment_2
```

### Step 2: Create Virtual Environment

```bash
# Create a virtual environment named 'cnn_env'
python3 -m venv cnn_env
```

This creates a folder `cnn_env/` with:
```
cnn_env/
├── bin/              # Executables and scripts
├── lib/              # Python packages directory
├── include/          # C headers
└── pyvenv.cfg       # Configuration file
```

### Step 3: Activate Virtual Environment

#### On Linux/Mac:
```bash
source cnn_env/bin/activate
```

#### On Windows (PowerShell):
```bash
cnn_env\Scripts\Activate.ps1
```

#### On Windows (Command Prompt):
```bash
cnn_env\Scripts\activate.bat
```

**How to know if activated:**
- Prompt shows `(cnn_env)` prefix
- `which python` shows path to venv's python

Example terminal after activation:
```
(cnn_env) user@computer:~/Documents/assignment_2$
```

### Step 4: Upgrade pip (Optional but recommended)

```bash
pip install --upgrade pip
```

### Step 5: Install Dependencies

```bash
# Using requirements.txt
pip install -r requirements.txt

# Or install individually
pip install tensorflow keras numpy matplotlib seaborn scikit-learn opencv-python jupyter
```

### Step 6: Verify Installation

```bash
python --version
pip list
```

You should see all the installed packages listed.

## Running Jupyter Notebook in Virtual Environment

Once activated, start Jupyter:

```bash
# From the virtual environment
jupyter notebook CNN_Image_Classification.ipynb
```

The notebook will automatically use the kernel from your virtual environment.

## Deactivating Virtual Environment

When done, deactivate the environment:

```bash
deactivate
```

The `(cnn_env)` prefix disappears from your prompt.

## Removing Virtual Environment

To completely remove the virtual environment:

```bash
# Simply delete the folder
rm -rf cnn_env/  # Linux/Mac
rmdir /s cnn_env  # Windows
```

## Troubleshooting Virtual Environment

### Issue: Command 'venv' not found

**Solution:**
```bash
# Install venv (Linux)
sudo apt-get install python3-venv

# Or use virtualenv instead
pip install virtualenv
python -m virtualenv cnn_env
```

### Issue: Permission denied when activating

**Solution (Linux/Mac):**
```bash
chmod +x cnn_env/bin/activate
source cnn_env/bin/activate
```

### Issue: Jupyter kernel not found

**Solution:**
```bash
# Install jupyter in the virtual environment
pip install jupyter ipykernel

# Register the kernel
python -m ipykernel install --user --name cnn_env --display-name "Python (CNN Env)"
```

### Issue: Different Python version

**Solution:**
```bash
# Create venv with specific Python version
python3.10 -m venv cnn_env
# or
python3.11 -m venv cnn_env
```

## Alternative: Conda Virtual Environment

If you prefer Conda (Anaconda/Miniconda):

```bash
# Create conda environment
conda create -n cnn_env python=3.10

# Activate
conda activate cnn_env

# Install packages
conda install -c conda-forge tensorflow keras numpy matplotlib seaborn scikit-learn opencv jupyter

# Deactivate
conda deactivate
```

## Best Practices

✓ **DO:**
- Create one venv per project
- Activate venv before installing packages
- Use requirements.txt for reproducibility
- Include venv/ in .gitignore if using git
- Document Python version used

✗ **DON'T:**
- Use system's global pip install for projects
- Install packages without virtual environment
- Use sudo with pip (except for system-wide installs)
- Commit virtual environment to version control

## Virtual Environment File Structure

After activation and installation:

```
assignment_2/
├── cnn_env/
│   ├── bin/
│   │   ├── activate          # Activation script
│   │   ├── python3           # Python executable
│   │   └── jupyter           # Jupyter executable
│   ├── lib/
│   │   └── python3.12/
│   │       └── site-packages/
│   │           ├── tensorflow/
│   │           ├── keras/
│   │           ├── numpy/
│   │           └── ...
│   └── pyvenv.cfg
├── CNN_Image_Classification.ipynb
├── requirements.txt
├── README.md
└── virtual_environment_setup.md
```

## Quick Reference

| Task | Command |
|------|---------|
| Create venv | `python3 -m venv cnn_env` |
| Activate (Linux/Mac) | `source cnn_env/bin/activate` |
| Activate (Windows) | `cnn_env\Scripts\activate` |
| Deactivate | `deactivate` |
| Install packages | `pip install -r requirements.txt` |
| List packages | `pip list` |
| Update pip | `pip install --upgrade pip` |
| Start Jupyter | `jupyter notebook` |

## Next Steps

1. **Activate the virtual environment**
2. **Install requirements**: `pip install -r requirements.txt`
3. **Launch notebook**: `jupyter notebook CNN_Image_Classification.ipynb`
4. **Run all cells**: Kernel → Restart & Run All

Enjoy your CNN project! 🚀
