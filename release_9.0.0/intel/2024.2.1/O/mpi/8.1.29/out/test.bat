#!/bin/bash -l
#PBS -N test.bat
#PBS -l walltime=2:00:00
#PBS -q main
#PBS -A p93300606
#PBS -l select=1:ncpus=128:mpiprocs=128
JOBID="`echo $PBS_JOBID | cut -d. -f1`"

module load ncarenv/24.12
module load intel/2024.2.1
module load ncarcompilers
module load cmake
module load conda/latest
module load julia
module load intel/2024.2.1 cray-mpich/8.1.29
module load netcdf/4.9.3

set -x
export ESMPY_DATA_DIR="/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/esmf-test-data/grids"
export ESMF_TEST_NUOPC_JULIA=ON
export ESMF_MPIRUN=mpiexec
export ESMF_DIR=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmf
export ESMF_COMPILER=intel
export ESMF_COMM=mpi
export ESMF_NETCDF=nc-config
export ESMF_BOPT='O'
export ESMF_TESTEXHAUSTIVE='ON'
export ESMF_TESTWITHTHREADS='ON'
module list >& /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/module-test.log
export WORK_ROOT=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0
export TEMP_ROOT=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0
cd $TEMP_ROOT/esmf
export ESMF_DIR=`pwd`
make install 2>&1| tee $WORK_ROOT/install.log
make all_tests 2>&1| tee $WORK_ROOT/test.log
export ESMFMKFILE=`find $PWD/DEFAULTINSTALLDIR -iname esmf.mk`
export CMAKE_PREFIX_PATH=$(dirname $ESMFMKFILE)/cmake/ESMF:${CMAKE_PREFIX_PATH}
cd ../nuopc-app-prototypes
./testProtos.sh 2>&1| tee $WORK_ROOT/nuopc.log
ssh derecho6 /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmpy_install.bat
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0
conda activate /glade/work/oehmke/ESMF_TESTING/conda_environments/esmf-test-scripts-environment-python3.13-numpy2.1
. esmpy_venv/bin/activate
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmf/src/addon/esmpy
make test 2>&1| tee /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmpy-test.log
deactivate
conda deactivate
