# CNN for CIFAR-10 Image Classification

## Project Overview
This project develops a Convolutional Neural Network (CNN) to classify images from the CIFAR-10 dataset into 10 object categories. The solution demonstrates deep learning concepts including convolution, pooling, batch normalization, and dropout regularization.

**Problem Solved:** Classify 32×32 pixel color images into 10 categories (airplane, automobile, bird, cat, deer, dog, frog, horse, ship, truck)

## Project Structure
```
assignment_2/
├── CNN_Image_Classification.ipynb  # Main Jupyter notebook with complete CNN implementation
├── requirements.txt                # Python package dependencies
├── README.md                       # This file
└── virtual_environment_setup.md    # Setup instructions for virtual environment
```

## Quick Start

### 1. Prerequisites
- Python 3.8 or higher
- pip package manager
- Jupyter Notebook or JupyterLab installed

### 2. Installation

#### Option A: Using System Python (Recommended for simplicity)
```bash
# Navigate to the project directory
cd /home/don/Documents/assignment_2

# Install required packages
pip install -r requirements.txt

# Launch Jupyter
jupyter notebook CNN_Image_Classification.ipynb
```

#### Option B: Using Virtual Environment (Recommended for isolation)
```bash
# Navigate to the project directory
cd /home/don/Documents/assignment_2

# Create a virtual environment
python3 -m venv cnn_env

# Activate virtual environment
source cnn_env/bin/activate  # On Windows: cnn_env\Scripts\activate

# Install required packages
pip install -r requirements.txt

# Launch Jupyter
jupyter notebook CNN_Image_Classification.ipynb
```

### 3. Running the Notebook
1. Open the notebook in your browser
2. Run all cells in sequence (Kernel → Restart & Run All)
3. The notebook will:
   - Load and visualize the CIFAR-10 dataset
   - Preprocess images with normalization and augmentation
   - Build and display the CNN architecture
   - Train the model on augmented data
   - Display training progress and metrics
   - Evaluate performance on test set
   - Visualize predictions (correct and incorrect)

## Notebook Sections

### Section 1: Import Required Libraries
- TensorFlow/Keras for deep learning
- NumPy for numerical operations
- Matplotlib/Seaborn for visualization
- scikit-learn for metrics

### Section 2: Load and Explore Dataset
- Load CIFAR-10 dataset (60,000 images)
- Visualize sample images from each class
- Display class distribution

### Section 3: Preprocess Image Data
- Normalize pixel values to [0, 1]
- Apply data augmentation (rotation, shifts, zoom, flips)
- Convert labels to one-hot encoding

### Section 4: Build CNN Architecture
- 3 convolutional blocks with Conv2D layers
- Batch Normalization for stable training
- MaxPooling for dimensionality reduction
- Dropout for regularization
- Dense layers for classification

### Section 5: Compile the Model
- Optimizer: Adam (learning_rate=0.001)
- Loss function: Categorical Crossentropy
- Metrics: Accuracy

### Section 6: Train the Neural Network
- 50 epochs with batch size 64
- Data augmentation on training set
- Early stopping with patience=10
- Learning rate reduction on validation loss plateau

### Section 7: Evaluate Model Performance
- Test set accuracy and loss
- Detailed classification report (precision, recall, F1-score)
- Confusion matrix visualization

### Section 8: Visualize Predictions
- Display correct predictions with confidence scores
- Show incorrect predictions with true labels
- Analyze model behavior patterns

### Section 9: Test on New Images & Summary
- Visualize predictions on random test images
- Comprehensive project summary
- Key insights and improvement suggestions

## Expected Results

The trained model typically achieves:
- **Train Accuracy:** ~85-92%
- **Test Accuracy:** ~75-82%
- **Training Time:** ~5-15 minutes (varies by hardware)

## Creating the 5-Minute Video

### Video Content Outline (5 minutes)

**Introduction (0:00-0:20)**
- "This project solves the problem of CIFAR-10 image classification using deep learning"
- Brief overview of the 10 object categories

**Problem Statement (0:20-0:50)**
- Explain why image classification is important
- Discuss the CIFAR-10 dataset
- Show sample images from the dataset

**Data Augmentation (0:50-1:20)**
- Explain why augmentation helps
- Show augmented image variations
- Discuss rotation, flipping, zooming techniques

**CNN Architecture (1:20-2:20)**
- Explain Convolutional layers (feature extraction)
- Explain Pooling layers (dimensionality reduction)
- Explain Dense layers (classification)
- Show the complete model summary
- Discuss BatchNormalization and Dropout for preventing overfitting

**Training Process (2:20-3:20)**
- Show training/validation accuracy graph
- Show training/validation loss graph
- Discuss convergence and learning patterns
- Explain callbacks (EarlyStopping, ReduceLROnPlateau)

**Results (3:20-4:30)**
- Display test accuracy and loss metrics
- Show confusion matrix interpretation
- Display correct vs incorrect predictions
- Discuss which classes are easy to classify
- Discuss which classes are confused with each other

**Conclusion (4:30-5:00)**
- Summarize project achievements
- Discuss potential improvements
- Future applications of the model

### Video Recording Tips

1. **Screen Recording Software:**
   - OBS Studio (Open Broadcaster Software) - Free
   - Camtasia - Professional
   - ScreenFlow (Mac) - Professional
   - RecordMyDesktop (Linux) - Free

2. **Recording Setup:**
   - Zoom in Jupyter for readability
   - Increase font size in notebook
   - Use clear, slow speech
   - Pause to allow viewers to follow

3. **Audio:**
   - Use a good quality microphone
   - Speak clearly and at a steady pace
   - Record in a quiet environment
   - Avoid background noise

4. **Video Quality:**
   - Record at 1080p or higher
   - Use 30-60 fps frame rate
   - Keep file format as MP4
   - Keep video under 5 minutes

### Recording Workflow

1. **Prepare:**
   - Clear desktop clutter
   - Have notebook ready to run
   - Test microphone and recording software
   - Create a brief script/outline

2. **Record Multiple Sections:**
   - Record introduction separately
   - Record CNN architecture explanation
   - Show output while explaining results
   - Record conclusion

3. **Edit (Optional):**
   - Combine recordings
   - Add intro/outro slides
   - Trim long pauses
   - Add background music (optional)

## Performance Optimization

### For GPU Acceleration:
```bash
# Install GPU-supported TensorFlow (requires CUDA/cuDNN)
pip install tensorflow[and-cuda]
```

### For Better Training Speed:
- Reduce batch size if running out of memory
- Use mixed precision training
- Implement model checkpointing

## Troubleshooting

### Issue: CUDA/GPU not detected
- **Solution:** Model will run on CPU, just slower

### Issue: Out of memory error
- **Solution:** Reduce batch size from 64 to 32 or 16

### Issue: Slow training
- **Solution:** Check Task Manager/Activity Monitor for other processes
- Ensure GPU is available
- Consider reducing dataset size for testing

### Issue: Jupyter won't start
```bash
# Reinstall Jupyter
pip install --upgrade jupyter
```

## Package Requirements

- **tensorflow** (2.13.0+): Deep learning framework
- **keras**: Neural network API (includes with TensorFlow)
- **numpy**: Numerical computing
- **matplotlib**: Plotting library
- **seaborn**: Statistical visualization
- **scikit-learn**: Machine learning utilities
- **opencv-python**: Image processing
- **jupyter**: Notebook interface

## Hardware Requirements

- **Minimum:** 4GB RAM, modern CPU
- **Recommended:** 8GB+ RAM, GPU (NVIDIA/AMD)
- **Storage:** 2GB for dataset and model

## File Sizes

- CIFAR-10 Dataset: ~170 MB
- Trained Model: ~50 MB (weights)
- Complete Notebook with outputs: ~500 MB

## References

- CIFAR-10 Dataset: https://www.cs.toronto.edu/~kriz/cifar.html
- TensorFlow Documentation: https://www.tensorflow.org/
- Keras API: https://keras.io/
- Convolutional Neural Networks: https://en.wikipedia.org/wiki/Convolutional_neural_network

## Author Notes

This implementation demonstrates:
- Data preprocessing and augmentation techniques
- Deep neural network architecture design
- Model training with regularization
- Comprehensive evaluation metrics
- Result visualization and interpretation

The code is well-commented for educational purposes and can be extended for transfer learning, ensemble methods, or other computer vision tasks.

## License

This project is for educational purposes.

---

**Ready to start?** Run the notebook by following the Quick Start section above!
