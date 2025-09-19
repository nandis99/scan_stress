#!/bin/bash
#SBATCH --job-name=Al
#SBATCH --ntasks-per-node=48
#SBATCH --cpus-per-task=1
#SBATCH --nodes=2
#SBATCH --time=20:00:00
##SBATCH --gres=gpu:8
#SBATCH --exclusive
##SBATCH --nodelist=cn2

echo "Number of Nodes Allocated      = $SLURM_JOB_NUM_NODES"
echo "Number of Tasks Allocated      = $SLURM_NTASKS"
echo "Number of Cores/Task Allocated = $SLURM_CPUS_PER_TASK"
echo "CPU on node                    = $SLURM_CPUS_ON_NODE"

module load spack
module load openmpi/5.0.6-gcc-13.3.0-ytficip nccl/2.23.4-1-gcc-13.3.0-xyspmp2 gdrcopy/2.4.1-gcc-13.3.0-dvwa323
export LIBRARY_PATH="/storage/dftfeDependenciesNoMKL/linAlgLibs/install/lib:$LIBRARY_PATH"


# paramFile="Al.scf.prm"
# for i in 0; do
#     sed -i "s/DOMAIN[[:space:]]*VECTORS[[:space:]]*FILE[[:space:]]*=.*/DOMAIN VECTORS FILE = domainVectors_${i}.inp/" "$paramFile"

#     outFile="Al.scf.domVec_${i}_new.out"
#     mpirun -n "$SLURM_NTASKS" /home/srinibasn/scanStress/build_highQuad/release/real/dftfe "$paramFile" > "$outFile"
# done
mpirun -n "$SLURM_NTASKS" /home/srinibasn/scanStress/build_highQuad/release/real/dftfe Al.scf_cpu.prm > Al.scf.domVec_0_cpu_new.out
