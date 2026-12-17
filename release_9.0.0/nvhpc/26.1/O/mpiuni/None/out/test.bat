#!/bin/bash -l
#PBS -N test.bat
#PBS -l walltime=2:00:00
#PBS -q main
#PBS -A p93300606
#PBS -l select=1:ncpus=128:mpiprocs=128
JOBID="`echo $PBS_JOBID | cut -d. -f1`"

module load ncarenv/25.10
module load ncarcompilers
module load cmake
module load nvhpc/26.1 
module load netcdf/4.9.3

set -x
export ESMF_DIR=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/nvhpc_26.1_mpiuni_O_release_9.0.0/esmf
export ESMF_COMPILER=nvhpc
export ESMF_COMM=mpiuni
export ESMF_NETCDF=nc-config
export ESMF_BOPT='O'
export ESMF_TESTEXHAUSTIVE='ON'
export ESMF_TESTWITHTHREADS='ON'
export ESMF_MPIRUN=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/nvhpc_26.1_mpiuni_O_release_9.0.0/esmf/src/Infrastructure/stubs/mpiuni/mpirun
module list >& /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/nvhpc_26.1_mpiuni_O_release_9.0.0/module-test.log
export WORK_ROOT=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/nvhpc_26.1_mpiuni_O_release_9.0.0
export TEMP_ROOT=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/nvhpc_26.1_mpiuni_O_release_9.0.0
cd $TEMP_ROOT/esmf
export ESMF_DIR=`pwd`
make install 2>&1| tee $WORK_ROOT/install.log
make all_tests 2>&1| tee $WORK_ROOT/test.log
export ESMFMKFILE=`find $PWD/DEFAULTINSTALLDIR -iname esmf.mk`
export CMAKE_PREFIX_PATH=$(dirname $ESMFMKFILE)/cmake/ESMF:${CMAKE_PREFIX_PATH}
