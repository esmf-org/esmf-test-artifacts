#!/bin/bash -l
module load ncarenv/23.09
module load gcc/12.2.0
module load ncarcompilers
module load cmake
module load cray-mpich/8.1.27
module load parallelio/2.6.2
module load conda/latest
module load gcc/12.2.0 cray-mpich/8.1.27
module load netcdf/4.9.2

set -x
export ESMPY_DATA_DIR="/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/esmf-test-data/grids"
export ESMF_MPIRUN=mpiexec
export ESMF_PIO=external
export ESMF_PIO_INCLUDE="$PIO/include"
export ESMF_PIO_LIBPATH="$PIO/lib"
export ESMF_DIR=/glade/derecho/scratch/oehmke/ESMF_TEST_RUN/gfortran_12.2.0_pio2.6.2_mpi_O_release_9.0.0/esmf
export ESMF_COMPILER=gfortran
export ESMF_COMM=mpi
export ESMF_NETCDF=nc-config
export ESMF_BOPT='O'
export ESMF_TESTEXHAUSTIVE='ON'
export ESMF_TESTWITHTHREADS='ON'
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/gfortran_12.2.0_pio2.6.2_mpi_O_release_9.0.0/esmf
export ESMFMKFILE=`find $PWD/DEFAULTINSTALLDIR -iname esmf.mk`
/glade/work/oehmke/ESMF_TESTING/esmf-test-scripts/py_env_creation/py_env_create --path /glade/work/oehmke/ESMF_TESTING/conda_environments --file environment-python3.8-numpy1.19.yml
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/gfortran_12.2.0_pio2.6.2_mpi_O_release_9.0.0
conda activate /glade/work/oehmke/ESMF_TESTING/conda_environments/esmf-test-scripts-environment-python3.8-numpy1.19
rm -rf esmpy_venv
python3 -m venv --system-site-packages esmpy_venv
. esmpy_venv/bin/activate
cd /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/gfortran_12.2.0_pio2.6.2_mpi_O_release_9.0.0/esmf/src/addon/esmpy
python3 -m pip install . 2>&1| tee /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/gfortran_12.2.0_pio2.6.2_mpi_O_release_9.0.0/esmpy-install.log
make download 2>&1| tee /glade/derecho/scratch/oehmke/ESMF_TEST_RUN/gfortran_12.2.0_pio2.6.2_mpi_O_release_9.0.0/esmpy-download.log
deactivate
conda deactivate
