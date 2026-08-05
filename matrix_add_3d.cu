#include <stdio.h>
#include <cuda_runtime.h>


__global__ void addMatrices3D(float *a, float *b, float *c, int depth, int rows, int cols)
{
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;
    int z = blockIdx.z * blockDim.z + threadIdx.z;

    if (x < cols && y < rows && z < depth)
    {
        int idx = z  * rows * cols + y * cols + x;
        c[idx] = a[idx] + b[idx];
    }
}

int main()
{
    const int depth = 1001;
    const int rows = 3;
    const int cols = 4;
    const int size = depth * rows * cols;



    float h_a[size];
    float h_b[size];
    float h_c[size];

    for (int i = 0; i < size; i++)
    {
        h_a[i] = i;
        h_b[i] = 100;
    }

    float *d_a, *d_b , *d_c;

    cudaMalloc(&d_a, size * sizeof(float));
    cudaMalloc(&d_b, size * sizeof(float));
    cudaMalloc(&d_c, size * sizeof(float));

    cudaMemcpy(d_a, h_a, size * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(d_b, h_b, size * sizeof(float), cudaMemcpyHostToDevice);

    dim3 block(8, 8, 4);
    dim3 grid((cols + block.x - 1) / block.x,
              (rows + block.y - 1) / block.y,
              (depth + block.z - 1) / block.z);
    addMatrices3D<<<grid, block>>>(d_a, d_b, d_c, depth, rows, cols);

    cudaMemcpy(h_c, d_c, size * sizeof(float), cudaMemcpyDeviceToHost);

    for (int z = 0; z < depth; z++)
    {
        printf("Layer %d\n", z);

        for (int y = 0; y < rows; y++)
        {
            for (int x = 0; x < cols; x++)
            {
                int idx = z * rows * cols + y * cols + x;
                printf("%.0f ", h_c[idx]);
            }
            printf("\n");
        }
        printf("\n");
    }

    cudaFree(d_a);
    cudaFree(d_b);
    cudaFree(d_c);

    return 0;
}