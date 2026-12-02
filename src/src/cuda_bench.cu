extern "C" {

#include <stdio.h>
#include <stdlib.h>
#include <cuda_runtime.h>
#include "sacinterface.h"

struct sample_t { cudaEvent_t start; cudaEvent_t stop; float ms;};

struct sample_t *cudaBenchInit() {
  struct sample_t *cube = (struct sample_t *)malloc(sizeof(struct sample_t));
  cudaEventCreate(&(cube->start));
  cudaEventCreate(&(cube->stop));
  return cube;
}

void cudaBenchStart(struct sample_t *cube) {
  cudaEventRecord(cube->start);
}

float cudaBenchStop(struct sample_t *cube) {
  cudaEventRecord(cube->stop);
  cudaEventSynchronize(cube->stop);

  cudaEventElapsedTime(&(cube->ms), cube->start, cube->stop);

  printf("%.6f ms\n", cube->ms);
  return cube->ms;
}

void cudaBenchDrop(struct sample_t *cube) {
  cudaEventDestroy(cube->start);
  cudaEventDestroy(cube->stop);
  free(cube);
}

}
