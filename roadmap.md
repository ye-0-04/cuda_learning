# CUDA Learning Roadmap

A progressive roadmap to learn CUDA, starting from the fundamentals and ending with projects similar to those found in industry (AI, computer vision, graphics, and HPC).

---

# Learning Objectives

By the end of this roadmap, you should understand:

- CUDA programming model (threads, blocks, grids)
- GPU memory hierarchy
- Performance optimization techniques
- Parallel algorithms
- GPU profiling and benchmarking
- Building real-world CUDA applications

---

# Beginner Projects

**Goal:** Learn the CUDA programming model and basic GPU programming.

---

## 1. Vector Addition

**Difficulty:** ⭐☆☆☆☆

### Concepts
- CUDA kernels
- Thread indexing
- Host vs Device memory
- `cudaMalloc`
- `cudaMemcpy`
- `cudaFree`

### What you'll build

Add two vectors in parallel on the GPU.

---

## 2. Matrix Addition

**Difficulty:** ⭐☆☆☆☆

### Concepts
- 2D thread indexing
- Grid dimensions
- Matrix memory layout

### What you'll build

Add two matrices using a 2D CUDA kernel.

---

## 3. RGB → Grayscale Image Converter

**Difficulty:** ⭐⭐☆☆☆

### Concepts
- One thread per pixel
- Image processing
- CUDA + OpenCV

### What you'll build

Convert RGB images into grayscale using the GPU.

---

## 4. Image Blur

**Difficulty:** ⭐⭐☆☆☆

### Concepts
- Neighboring pixels
- Boundary conditions
- Image convolution

### What you'll build

Implement:
- Box Blur
- Gaussian Blur

Later optimize using Shared Memory.

---

## 5. Naive Matrix Multiplication

**Difficulty:** ⭐⭐☆☆☆

### Concepts
- 2D blocks
- Matrix multiplication
- Memory access patterns

### What you'll build

Multiply two matrices without optimization.

---

# Intermediate Projects

**Goal:** Learn how to write fast CUDA code.

---

## 6. Optimized Matrix Multiplication

**Difficulty:** ⭐⭐⭐☆☆

### Concepts
- Shared Memory
- Tiling
- Synchronization
- Memory Coalescing

### What you'll build

A tiled matrix multiplication kernel that significantly outperforms the naive implementation.

---

## 7. Parallel Reduction

**Difficulty:** ⭐⭐⭐☆☆

### Concepts
- Tree reduction
- Warp divergence
- Synchronization

### What you'll build

Compute the sum of a large array in parallel.

Applications include:
- Sum
- Maximum
- Minimum
- Average

---

## 8. Histogram Computation

**Difficulty:** ⭐⭐⭐☆☆

### Concepts
- Atomic operations
- Memory contention
- Parallel counting

### What you'll build

Generate an image histogram on the GPU.

---

## 9. Prefix Sum (Scan)

**Difficulty:** ⭐⭐⭐⭐☆

### Concepts
- Inclusive Scan
- Exclusive Scan
- Parallel prefix algorithms

### Applications
- Radix Sort
- Graph Algorithms
- Stream Compaction
- Particle Systems

---

## 10. Image Convolution

**Difficulty:** ⭐⭐⭐⭐☆

### Concepts
- Shared Memory
- Constant Memory
- Kernel optimization

### Filters
- Sobel
- Gaussian
- Sharpen
- Emboss

---

## 11. Mandelbrot Renderer

**Difficulty:** ⭐⭐⭐☆☆

### Concepts
- Independent pixel computation
- Complex numbers
- Massive parallelism

### What you'll build

An interactive Mandelbrot fractal renderer.

---

# Advanced Projects

**Goal:** Learn algorithms commonly used in production GPU software.

---

## 12. Parallel Radix Sort

**Difficulty:** ⭐⭐⭐⭐☆

### Concepts
- Scan
- Scatter
- Bucket operations

Sorting is one of CUDA's most fundamental workloads.

---

## 13. N-Body Simulation

**Difficulty:** ⭐⭐⭐⭐☆

### Concepts
- O(N²) computations
- Shared Memory optimization
- Floating-point performance

### What you'll build

A gravitational simulation of thousands of particles.

---

## 14. Fluid Simulation

**Difficulty:** ⭐⭐⭐⭐⭐

### Concepts
- Numerical methods
- PDE solvers
- Stencil computations

### Simulations
- Water
- Smoke
- Fire

---

## 15. Particle System

**Difficulty:** ⭐⭐⭐⭐☆

### Concepts
- Millions of particles
- GPU animation
- CUDA + OpenGL interoperability

### Effects
- Fireworks
- Explosions
- Sand
- Snow

---

## 16. GPU Ray Tracer

**Difficulty:** ⭐⭐⭐⭐⭐

### Concepts
- Ray tracing
- Reflections
- Shadows
- Lighting

### Advanced Features
- BVH Acceleration
- Anti-aliasing

---

## 17. GPU Path Tracer

**Difficulty:** ⭐⭐⭐⭐⭐

### Concepts
- Monte Carlo Sampling
- Physically Based Rendering
- Russian Roulette
- Denoising

---

## 18. Neural Network From Scratch

**Difficulty:** ⭐⭐⭐⭐⭐

### Concepts
- Matrix Multiplication
- Forward Pass
- Backpropagation
- Gradient Descent

### Implement
- Linear Layers
- ReLU
- Softmax
- Cross Entropy
- SGD

No deep learning frameworks.

---

## 19. Conway's Game of Life

**Difficulty:** ⭐⭐⭐⭐☆

### Concepts
- Cellular Automata
- Neighbor computations
- Visualization

---

## 20. GPU Breadth-First Search (BFS)

**Difficulty:** ⭐⭐⭐⭐⭐

### Concepts
- Parallel graph traversal
- Frontier expansion
- Irregular memory access

---

# Expert-Level Projects

These projects resemble work done in AI infrastructure, graphics, and high-performance computing.

---

## Custom GEMM Library

Reimplement matrix multiplication aiming to approach cuBLAS performance.

Topics:
- Shared Memory
- Register Blocking
- Tensor Cores (optional)
- Loop Unrolling

---

## Transformer Inference Engine

Implement inference for a transformer model.

Topics:
- Matrix Multiplication
- Attention
- Softmax
- LayerNorm
- KV Cache
- Kernel Fusion

---

## FlashAttention

Implement the FlashAttention algorithm from the research paper.

Topics:
- IO-aware algorithms
- Shared Memory
- Kernel Fusion
- Performance optimization

---

## GPU Physics Engine

Implement a real-time physics engine.

Possible features:
- Rigid Bodies
- Collision Detection
- Constraints

---

## GPU Database Engine

Accelerate database operations on the GPU.

Examples:
- Parallel filtering
- Sorting
- Aggregation
- Joins

---

## CUDA SLAM Pipeline

Build a GPU-accelerated SLAM system.

Potential modules:
- Feature extraction
- Stereo matching
- Pose estimation
- Point cloud generation

---

## Real-Time Stereo Depth Estimation

Build a CUDA pipeline for stereo vision.

Pipeline:
- Stereo Matching
- Disparity Map
- Depth Estimation
- Point Cloud Generation

---

## CUDA Renderer

Build a modern GPU renderer.

Possible features:
- Ray Tracing
- Path Tracing
- BVH
- PBR Materials

---

# Suggested Learning Timeline

## Month 1

### Week 1
- Vector Addition
- Matrix Addition
- RGB → Grayscale

### Week 2
- Matrix Multiplication
- Shared Memory Optimization
- Image Blur

### Week 3
- Parallel Reduction
- Histogram
- Prefix Sum

### Week 4
- Convolution
- Mandelbrot Renderer

---

## Month 2

- Parallel Radix Sort
- N-Body Simulation
- Conway's Game of Life

---

## Month 3

- GPU Ray Tracer
- Neural Network From Scratch
- GPU Breadth-First Search

---

## Month 4+

Choose one specialization:

### AI Systems
- Transformer Inference
- FlashAttention
- Custom GEMM

### Graphics
- Path Tracer
- CUDA Renderer
- Physics Engine

### Computer Vision
- Stereo Depth Estimation
- CUDA SLAM
- Image Processing Pipeline

### High Performance Computing
- Parallel Algorithms
- Custom Memory Allocators
- GPU Database Engine

---

# Recommended Learning Order

- [ ] Vector Addition
- [ ] Matrix Addition
- [ ] RGB → Grayscale
- [ ] Image Blur
- [ ] Naive Matrix Multiplication
- [ ] Shared Memory Matrix Multiplication
- [ ] Parallel Reduction
- [ ] Histogram
- [ ] Prefix Sum
- [ ] Image Convolution
- [ ] Mandelbrot Renderer
- [ ] Parallel Radix Sort
- [ ] N-Body Simulation
- [ ] Particle System
- [ ] Fluid Simulation
- [ ] Conway's Game of Life
- [ ] GPU Breadth-First Search
- [ ] GPU Ray Tracer
- [ ] GPU Path Tracer
- [ ] Neural Network From Scratch
- [ ] Custom GEMM
- [ ] Transformer Inference Engine
- [ ] FlashAttention
- [ ] CUDA SLAM
- [ ] Stereo Depth Estimation
- [ ] CUDA Renderer

---

# Final Goal

By completing this roadmap, you will have experience with:

- CUDA Programming
- GPU Memory Hierarchy
- Parallel Algorithms
- Image Processing
- Computer Graphics
- Scientific Computing
- AI Infrastructure
- Performance Optimization
- Profiling and Benchmarking
- Production-level CUDA Development

These are the same categories of skills expected in roles involving GPU programming, high-performance computing (HPC), graphics, computer vision, and AI systems engineering.