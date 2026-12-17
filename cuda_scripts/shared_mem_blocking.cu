#include<cstdlib>
#include<cstdio>
#include<cuda_runtime.h>

#define CEIL_DIV(M,N) (((M)+(N-1))/ (N))

template <const int BLOCKSIZE>

__global__ void shared_mem_block (int M, int M, int K, const float* A, const float* B, float* C, int alpha, int beta){

    //identifying the current block 
    int cRow = blockIdx.y * BLOCKSIZE;
    int cCol = blockIdx.x * BLOCKSIZE;

    //identifying current row
    int threadRow = threadIdx.x / BLOCKSIZE;
    //identifying current column
    int threadCol = threadIdx.x % BLOCKSIZE;

    //moving the memory pointer to the desired block
    A += cRow * K;
    B += cCol;
    C += cRow * N + cCol;
    
    //creating shared variable
    __shared__ float As[BLOCKSIZE * BLOCKSIZE];
    __shared__ float Bs[BLOCKSIZE * BLOCKSIZE];

    for(int bk=0; bk<K; bk = bk + BLOCKSIZE){
        //populating the shared variable
        As[threadRow * BLOCKSIZE + threadCol] = A[threadRow * K + threadCol];
        Bs[threadRow * BlOCKSIZE + threadcol] =  B[threadRow * N + threadCol];

         //sync threads
        __syncthreads();

        //move the memory pointer to the next block
        A += BLOCKSIZE * K;
        B += BLOCKSIZE;

        for(int dotidx=0; dotidx<BLOCKSIZE; dotidx++){
            tmp = As[threadRow*K+dotidx] * Bs[dotidx*N+threadCol];
        }

        __syncthreads();

        C[threadRow * N + threadCol] = alpha * temp + beta * C[threadRow * N + threadCol];
    }

    
    

    //sync threads
    __syncthreads();

    
    A += BLOCKSIZE * K;
    B += BLOCKSIZE;

    



}