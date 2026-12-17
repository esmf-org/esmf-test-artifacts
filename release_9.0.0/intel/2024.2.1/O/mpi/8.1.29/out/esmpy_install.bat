#!/bin/bash -l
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
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmf
export ESMFMKFILE=`find $PWD/DEFAULTINSTALLDIR -iname esmf.mk`
/glade/work/oehmke/ESMF_TESTING/esmf-test-scripts/py_env_creation/py_env_create --path /glade/work/oehmke/ESMF_TESTING/conda_environments --file environment-python3.13-numpy2.1.yml
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0
conda activate /glade/work/oehmke/ESMF_TESTING/conda_environments/esmf-test-scripts-environment-python3.13-numpy2.1
rm -rf esmpy_venv
python3 -m venv --system-site-packages esmpy_venv
. esmpy_venv/bin/activate
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmf/src/addon/esmpy
python3 -m pip install . 2>&1| tee /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmpy-install.log
make download 2>&1| tee /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/intel_2024.2.1_mpi_O_release_9.0.0/esmpy-download.log
deactivate
conda deactivate
