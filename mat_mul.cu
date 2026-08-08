#include <stdlib.h>
#include <stdio.h>
#include <cuda_runtime.h>


__global__ void matmul(float *mat1, float *mat2, float *mat3, int rows1, int cols2, int cols1)
{
    int row = blockIdx.y * blockDim.y + threadIdx.y;
    int col = blockIdx.x * blockDim.x + threadIdx.x;

    if (row < rows1 && col < cols1)
    {
        float sum = 0.0;
        for (int k = 0; k < cols1; k++)
        {
            sum += mat1[row * cols1 + k] * mat2[k * cols2 + col];
        }

        mat3[row * cols2 + col] = sum;
    }
}
int main()
{
    int rows1 = 3;
    int cols1 = 4;
    int rows2 = 4;
    int cols2 = 7;

    int size1 = rows1 * cols1;
    int size2 = rows2 * cols2;

    float *mat1 = (float*)malloc(size1 * sizeof(float));
    float *mat2 = (float*)malloc(size2 * sizeof(float));

    int rows3 = rows1;
    int cols3 = cols2;
    int size3 = rows3 * cols3;

    float *mat3 = (float*)malloc(size3 * sizeof(float));

    float *mat1_gpu;
    float *mat2_gpu;
    float *mat3_gpu;

    cudaMalloc(&mat1_gpu, size1 * sizeof(float));
    cudaMalloc(&mat2_gpu, size2 * sizeof(float));
    cudaMalloc(&mat3_gpu, size3 * sizeof(float));

    for (int i = 0; i < size1; i++)
    {
        mat1[i] = i;
    }
    for (int i = 0; i < size2; i++)
    {
        mat2[i] = i;
    }
    cudaMemcpy(mat1_gpu, mat1, size1 * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(mat2_gpu, mat2, size2 * sizeof(float), cudaMemcpyHostToDevice);

    dim3 blocks(16,16);
    dim3 grid((cols3 + blocks.x - 1) / blocks.x , (rows3 + blocks.y - 1) / blocks.y);

    matmul<<<grid, blocks>>>(mat1_gpu, mat2_gpu, mat3_gpu, rows1, cols2, cols1);
    cudaDeviceSynchronize();

    cudaMemcpy(mat3, mat3_gpu, size3 * sizeof(float), cudaMemcpyDeviceToHost);

    for (int i = 0; i < size3; i++)
    {
        printf("num %d: %f\n", i , mat3[i]);
    }
    free(mat1);
    free(mat2);
    free(mat3);
    cudaFree(mat1_gpu);
    cudaFree(mat2_gpu);
    cudaFree(mat3_gpu);


    return 0;
}