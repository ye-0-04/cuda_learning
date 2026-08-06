#include <iostream>
#include <stdio.h>
#include <stdlib.h>
#include <opencv2/opencv.hpp>
#include <opencv2/core/core.hpp>
#include <opencv2/highgui/highgui.hpp>


using namespace std;
using namespace cv;


__global__ void greyscale_convertion(unsigned char *og_image , unsigned char* grey, int pixels)
{
    int pixel = blockIdx.x *  blockDim.x + threadIdx.x;

    if (pixel >= pixels)
    {
        return;
    }
    int idx = pixel * 3;

    unsigned char b = og_image[idx];
    unsigned char g = og_image[idx + 1];
    unsigned char r = og_image[idx + 2];

    grey[pixel] = (r + g + b) / 3;
}

int main()
{

    Mat Input_Image = imread("daemon.jpg");

    int size = Input_Image.rows * Input_Image.cols;
    unsigned char *grey_scaled_image;
    int width = Input_Image.cols;
    int height = Input_Image.rows;

    unsigned char* og_image_gpu;
    unsigned char* grey_image_gpu;

    grey_scaled_image = (unsigned char*)malloc(size);

    cudaMalloc(&og_image_gpu, size * Input_Image.channels() * sizeof(unsigned char));
    cudaMalloc(&grey_image_gpu, size * sizeof(unsigned char));

    cudaMemcpy(og_image_gpu, Input_Image.data, size * Input_Image.channels() * sizeof(unsigned char), cudaMemcpyHostToDevice);

    int threads = 256;
    int blocks = (size + threads - 1) / threads;

    greyscale_convertion<<<blocks, threads>>>(og_image_gpu,grey_image_gpu,size);

    cudaDeviceSynchronize();

    cudaMemcpy(grey_scaled_image, grey_image_gpu, size * sizeof(unsigned char), cudaMemcpyDeviceToHost);

    Mat grey_daemon(height, width, CV_8UC1, grey_scaled_image);

    imwrite("grey_daemon.png",grey_daemon );

    cudaFree(og_image_gpu);
    cudaFree(grey_image_gpu);
    free(grey_scaled_image);
    return 0;
}