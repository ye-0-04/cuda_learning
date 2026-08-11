#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>

__global__ void mat_mul_optimized(float *mat1 , float *mat2, float *mat3, int row1 , int col2, int col1)
{
    int row = blockIdx.y * 16 + threadIdx.y;
    int col = blockIdx.x * 16 + threadIdx.x;

    __shared__ float tilea[16][16];
    __shared__ float tileb[16][16];

    float sum = 0.0f;
    int tiles = (col1 + 15) / 16;

    for (int t = 0; t < tiles; t++)
    {
        int a_col = t * 16 + threadIdx.x;
        int b_row = t * 16 + threadIdx.y;

        if (row < row1 && a_col < col1)
        {
            tilea[threadIdx.y][threadIdx.x] = mat1[row * col1 + a_col];
        }
        else
            tilea[threadIdx.y][threadIdx.x] = 0.0f;

        // Load B tile
        if (b_row < col1 && col < col2)
            tileb[threadIdx.y][threadIdx.x] =
                mat2[b_row * col2 + col];
        else
            tileb[threadIdx.y][threadIdx.x] = 0.0f;

        // Make sure the entire tile is loaded
        __syncthreads();

        for (int k = 0; k < 16; k++)
        {
            sum += tilea[threadIdx.y][k] *
                   tileb[k][threadIdx.x];
        }

        // Make sure nobody starts overwriting the tiles
        // before all threads are finished using them
        __syncthreads();
    }
    if (row < row1 && col < col2)
    {
        mat3[row * col2 + col] = sum;
    }
}
int main()
{
    int b = 10;
    int size = b * b;

    float *mat_1 = (float*)malloc(size * sizeof(float));
    float *mat_2 = (float*)malloc(size * sizeof(float));
    float *mat_3 = (float*)malloc(size * sizeof(float));

    for (int i = 0; i < size; i++)
    {
        mat_1[i] = 2.0 * i;
        mat_2[i] = 5.0 * i;
    }
    float *mat_1_gpu;
    float *mat_2_gpu;
    float *mat_3_gpu;

    cudaMalloc(&mat_1_gpu, size);
    cudaMalloc(&mat_2_gpu, size);
    cudaMalloc(&mat_3_gpu, size);

    cudaMemcpy(mat_1_gpu, mat_1, size * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(mat_2_gpu, mat_2, size * sizeof(float), cudaMemcpyHostToDevice);

    dim3 blocks(16,16);
    dim3 grid((b + blocks.x - 1) / blocks.x , (b + blocks.y - 1) / blocks.y);

    mat_mul_optimized<<<grid, blocks>>>(mat_1_gpu, mat_2_gpu, mat_3_gpu, b , b, b);

    cudaDeviceSynchronize();

    cudaMemcpy(mat_3, mat_3_gpu, size * sizeof(float), cudaMemcpyHostToDevice);

    for (int i = 0; i < size; i++)
    {
        printf("number %d: %f\n", i , mat_3[i]);
    }
    free(mat_1);
    free(mat_2);
    free(mat_3);
    cudaFree(mat_1_gpu);
    cudaFree(mat_2_gpu);
    cudaFree(mat_3_gpu);
    return 0;

}

