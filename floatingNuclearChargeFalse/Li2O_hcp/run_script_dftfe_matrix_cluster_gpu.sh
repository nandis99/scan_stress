#!/bin/bash
#. /shared/spack/share/spack/setup-env.sh
#SBATCH --job-name=Al # Job name
#SBATCH --ntasks-per-node=8
#SBATCH --cpus-per-task=1
#SBATCH --nodes=1
#SBATCH --time=20:00:00 # Time limit hrs:min:sec
#SBATCH --gres=gpu:8
#SBATCH --exclusive
#SBATCH --nodelist=cn1

ulimit -c 0

echo "Number of Nodes Allocated      = $SLURM_JOB_NUM_NODES"
echo "Number of Tasks Allocated      = $SLURM_NTASKS"
echo "Number of Cores/Task Allocated = $SLURM_CPUS_PER_TASK"
#echo "CPU bind Info  = $SLURM_CPU_BIND"    
echo "CPU on node  = $SLURM_CPUS_ON_NODE"         

module load spack
module load openmpi/5.0.6-gcc-13.3.0-ytficip nccl/2.23.4-1-gcc-13.3.0-xyspmp2 gdrcopy/2.4.1-gcc-13.3.0-dvwa323
export LIBRARY_PATH="/storage/dftfeDependenciesNoMKL/linAlgLibs/install/lib:$LIBRARY_PATH"

param_file="Li2O_scf.prm"
exe="/home/srinibasn/dftfe_scanStress/build_highQuad/release/complex/dftfe"

paramFile="Li2O_scf.prm"
for i in neg3 neg2 neg1 1 2 3; do
    sed -i "s/CELL[[:space:]]*STRESS[[:space:]]*=.*/CELL STRESS = false/" "$paramFile"
    sed -i "s/ION[[:space:]]*FORCE[[:space:]]*=.*/ION FORCE = false/" "$paramFile"
    sed -i "s/DOMAIN[[:space:]]*VECTORS[[:space:]]*FILE[[:space:]]*=.*/DOMAIN VECTORS FILE = domainBoundingVectorsCurrent_${i}.chk/" "$paramFile"

    outFile="Li2O_scf.domVec_${i}.out"
    mpirun -n "$SLURM_NTASKS" /home/srinibasn/dftfe_scanStress/build_highQuad/release/complex/dftfe "$paramFile" > "$outFile"

done
