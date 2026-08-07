#include <iostream>
#include <stdio.h>
#include <stdlib.h>
#include <opencv2/opencv.hpp>
#include <opencv2/core/core.hpp>
#include <opencv2/highgui/highgui.hpp>

using namespace cv;

__global__ void blury(unsigned char* in, unsigned char* out, int width, int height)
{
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    if (x >= width || y >= height)
    {
        return;
    }
    float r = 0.0f;
    float g = 0.0f;
    float b = 0.0f;
    int count = 0;

    for (int ky = -10; ky <= 10; ky++)
    {
        for (int kx = -10; kx <= 10; kx++)
        {
            int nx = x + kx;
            int ny = y + ky;

            if (nx >= 0 && nx < width && ny >= 0 && ny < height)
            {
                int idx = (ny * width + nx) * 3;

                r += in[idx + 0];
                g += in[idx + 1];
                b += in[idx + 2];

                count ++;
            }
        }
    }

    int outIdx = (y * width + x) * 3;

    out[outIdx + 0] = (unsigned char)(r / count);
    out[outIdx + 1] = (unsigned char)(g / count);
    out[outIdx + 2] = (unsigned char)(b / count);


}
int main()
{

    Mat input_image = imread("daemon.jpg");

    int rows = input_image.rows;
    int cols = input_image.cols;

    int size = rows * cols * input_image.channels();

    unsigned char* blurred_image =
    (unsigned char*)malloc(size * sizeof(unsigned char));

    unsigned char* og_image_gpu;
    unsigned char* blurred_image_gpu;

    cudaMalloc(&og_image_gpu, size * sizeof(unsigned char));
    cudaMalloc(&blurred_image_gpu, size * sizeof(unsigned char));

    cudaMemcpy(og_image_gpu,input_image.data, size * sizeof(unsigned char), cudaMemcpyHostToDevice );

    dim3 blocks(16,16);
    dim3 grid((cols + blocks.x - 1) / blocks.x , (rows + blocks.y - 1) / blocks.y);

    blury<<<grid, blocks>>>(og_image_gpu, blurred_image_gpu, cols, rows);
    cudaDeviceSynchronize();

    cudaMemcpy(blurred_image,blurred_image_gpu, size * sizeof(unsigned char), cudaMemcpyDeviceToHost );

    Mat blurred_daemon(rows, cols, CV_8UC3, blurred_image);
    imwrite("blur_daemon.png",blurred_daemon );

    cudaFree(og_image_gpu);
    cudaFree(blurred_image_gpu);
    free(blurred_image);
    return 0;
}