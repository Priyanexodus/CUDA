#include<cstdlib>
#include<cstdio>
#include<cuda_runtime.h>

__global__ void naive_kernel(int M, int N, int K, float* A, float* B, float* C, int alpha, int beta){
    int row = blockIdx.y * blockDim.y + threadIdx.y;
    int col = blockIdx.X * blockDim.x + threadIdx.x;

    if( row<M && col<N){
        float sum = 0.0f;
        for(int k=0; k<K; ++k){
            sum += A[row*K+k] * B[k*N+col];
        }
        C[row*N+col] = alpha*sum + beta*c[row*N+col];
        
    }
}