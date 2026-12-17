#include<cstdlib>
#include<cstdio>
#include<cuda_runtime.h>

template <const uint BLOCKSIZE>
__global__ void coalescing(int M, int N, int K, const float* A, const float* B, float* C, float alpha, float beta){

    const int row =   BLOCKSIZE * blockIdx.y + ( threadIdx.x /BLOCKSIZE);
    const int col = BLOCKSIZE * blockIdx.x + ( threadIdx.x / BLOCKSIZE);

    if ( row<M && col<N){
        float sum=0;
        for(int k=0; k<K; ++k){
             sum += A[row*K+k] * B[k*N+col];
        }
        C[row*N+col] = alpha*sum + beta*C[row*N+col];
    }
}