#!/bin/bash
#SBATCH --job-name=Alfcc # Job name
#SBATCH --ntasks-per-node=8
#SBATCH --cpus-per-task=1
#SBATCH --nodes=1
#SBATCH --time=10:00:00 # Time limit hrs:min:sec
#SBATCH --gres=gpu:8

echo "Number of Nodes Allocated      = $SLURM_JOB_NUM_NODES"
echo "Number of Tasks Allocated      = $SLURM_NTASKS"
echo "Number of Cores/Task Allocated = $SLURM_CPUS_PER_TASK"

module load spack
module load libxc/7.0.0-nvhpc-24.11-xa2iwnv nvhpc/24.11-gcc-13.3.0-2gaq24r netlib-scalapack/2.2.0-nvhpc-24.11-y6xvrec openmpi/5.0.6-nvhpc-24.11-qpxmvch

cd $SLURM_SUBMIT_DIR

mpirun --bind-to-core -n $SLURM_NTASKS ./binding.sh /storage/qeNoMKL/qeGPU/PW/src/pw.x -inp Al.scf.in >  Al.scf_pbe_3_new.out
