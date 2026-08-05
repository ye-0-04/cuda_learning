#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>



__global__ void addMatrices2D(float *a, float *b, float *c, int rows, int cols)
{
    int col = blockIdx.x * blockDim.x + threadIdx.x;
    int row = blockIdx.y * blockDim.y + threadIdx.y;

    if (row < rows && col < cols)
    {
        int idx = row * cols  + col;
        c[idx] = a[idx] + b[idx];
    }
}

int main()
{
    const int rows = 3;
    const int cols = 4;
    const int size = rows * cols;


    float h_a[size];
    float h_b[size];
    float h_c[size];

    for (int i = 0; i < size; i++)
    {
        h_a[i] = i + 1;
        h_b[i] = 100 + i;
    }

    float *d_a , *d_b , *d_c;

    cudaMalloc(&d_a, size * size * sizeof(float));
    cudaMalloc(&d_b, size * size * sizeof(float));
    cudaMalloc(&d_c, size * size * sizeof(float));

    cudaMemcpy(d_a, h_a, size * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(d_b, h_b, size * sizeof(float), cudaMemcpyHostToDevice);

    dim3 block(16 , 16);
    dim3 grid((cols + block.x - 1) / block.x , (rows + block.y - 1) / block.y);


    addMatrices2D<<<grid, block>>>(d_a, d_b, d_c, rows , cols);

    cudaMemcpy(h_c, d_c, size * sizeof(float), cudaMemcpyDeviceToHost);

        for (int r = 0; r < rows; r++)
    {
        for (int c = 0; c < cols; c++)
        {
            printf("%.0f ", h_c[r * cols + c]);
        }
        printf("\n");
    }

    cudaFree(d_a);
    cudaFree(d_b);
    cudaFree(d_c);

    return 0;

}