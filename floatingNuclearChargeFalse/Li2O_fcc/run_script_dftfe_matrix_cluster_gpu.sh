#!/bin/bash
#SBATCH --job-name=Al
#SBATCH --ntasks-per-node=8
#SBATCH --cpus-per-task=1
#SBATCH --nodes=1
#SBATCH --time=20:00:00
#SBATCH --gres=gpu:8
#SBATCH --exclusive
##SBATCH --nodelist=cn2

echo "Number of Nodes Allocated      = $SLURM_JOB_NUM_NODES"
echo "Number of Tasks Allocated      = $SLURM_NTASKS"
echo "Number of Cores/Task Allocated = $SLURM_CPUS_PER_TASK"
echo "CPU on node                    = $SLURM_CPUS_ON_NODE"

module load spack
module load openmpi/5.0.6-gcc-13.3.0-ytficip nccl/2.23.4-1-gcc-13.3.0-xyspmp2 gdrcopy/2.4.1-gcc-13.3.0-dvwa323
export LIBRARY_PATH="/storage/dftfeDependenciesNoMKL/linAlgLibs/install/lib:$LIBRARY_PATH"


paramFile="Li2O_scf_r2scan.prm"
for i in 0 neg3 neg2 neg1 1 2 3; do
    sed -i "s/DOMAIN[[:space:]]*VECTORS[[:space:]]*FILE[[:space:]]*=.*/DOMAIN VECTORS FILE = domainVectors_${i}.inp/" "$paramFile"

    outFile="Li2O_scf_r2scan.domVec_${i}.out"
    mpirun -n "$SLURM_NTASKS" /home/srinibasn/dftfe_scanStress/build_highQuad/release/complex/dftfe "$paramFile" > "$outFile"
    sed -i "s/CELL[[:space:]]*STRESS[[:space:]]*=.*/CELL STRESS = false/" "$paramFile"
    sed -i "s/ION[[:space:]]*FORCE[[:space:]]*=.*/ION FORCE = false/" "$paramFile"
done
