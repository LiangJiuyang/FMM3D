#!/bin/sh
exec sh ../run_fmm_suite.sh ../../print_testreslap.txt \
    ./int2-test-laprouts3d ./int2-test-lfmm3d \
    ./int2-test-lfmm3d-scale ./int2-test-lfmm3d-vec
