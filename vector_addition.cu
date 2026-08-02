#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>

#define N 10240

__global__ void vectorAdd(float *a, float *b , float *c)
{
    int idx = blockIdx.x * blockDim.x + threadIdx.x;

    if (idx < N)
    {
        c[idx] = a[idx] + b[idx];
    }
}
int main()
{
    size_t size = N * sizeof(float);

    float *h_a = (float*)malloc(size);
    float *h_b = (float*)malloc(size);
    float *h_c = (float*)malloc(size);

    for (int i = 0; i < N; i++)
    {
        h_a[i] = i;
        h_b[i] = 1 * 2;
    }
    
    float *d_a , *d_b , *d_c;

    cudaMalloc(&d_a , size);
    cudaMalloc(&d_b , size);
    cudaMalloc(&d_c , size);

    cudaMemcpy(d_a , h_a, size , cudaMemcpyHostToDevice);
    cudaMemcpy(d_b , h_b, size , cudaMemcpyHostToDevice);

    int threads = 256;
    int blocks = (N + threads - 1) / threads;

    vectorAdd<<<blocks, threads>>>(d_a , d_b , d_c);

    cudaDeviceSynchronize();
    cudaMemcpy(h_c , d_c , size , cudaMemcpyDeviceToHost);

    for (int i = 0; i < 10 ; i++)
    {
        printf("%.0f + %.0f = %.0f\n", h_a[i], h_b[i] , h_c[i]);
    }

    cudaFree(d_a);
    cudaFree(d_b);
    cudaFree(d_c);

    free(h_a);
    free(h_b);
    free(h_c);

    return 0;
}