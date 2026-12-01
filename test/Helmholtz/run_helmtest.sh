#!/bin/sh
exec sh ../run_fmm_suite.sh ../../print_testreshelm.txt \
    ./int2-test-helmrouts3d ./int2-test-hfmm3d ./int2-test-hfmm3d-scale \
    ./int2-test-hfmm3d-vec ./int2-test-hfmm3d-mps
