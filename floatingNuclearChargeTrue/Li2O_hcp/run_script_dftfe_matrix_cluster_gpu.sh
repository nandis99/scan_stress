#!/bin/bash
#. /shared/spack/share/spack/setup-env.sh
#SBATCH --job-name=Al # Job name
#SBATCH --ntasks-per-node=8
#SBATCH --cpus-per-task=1
#SBATCH --nodes=2
#SBATCH --time=20:00:00 # Time limit hrs:min:sec
#SBATCH --gres=gpu:8
#SBATCH --exclusive
#SBATCH --nodelist=cn2

ulimit -c 0

echo "Number of Nodes Allocated      = $SLURM_JOB_NUM_NODES"
echo "Number of Tasks Allocated      = $SLURM_NTASKS"
echo "Number of Cores/Task Allocated = $SLURM_CPUS_PER_TASK"
#echo "CPU bind Info  = $SLURM_CPU_BIND"    
echo "CPU on node  = $SLURM_CPUS_ON_NODE"         

module load spack
module load openmpi/5.0.6-gcc-13.3.0-ytficip nccl/2.23.4-1-gcc-13.3.0-xyspmp2 gdrcopy/2.4.1-gcc-13.3.0-dvwa323
export LIBRARY_PATH="/storage/dftfeDependenciesNoMKL/linAlgLibs/install/lib:$LIBRARY_PATH"

exe="/home/srinibasn/scanStress/build_highQuad/release/complex/dftfe"

# paramFile="Li2O_scf_groupSymmTrue.prm"
# for i in 0; do
#     sed -i "s/DOMAIN[[:space:]]*VECTORS[[:space:]]*FILE[[:space:]]*=.*/DOMAIN VECTORS FILE = domainBoundingVectorsCurrent_${i}.chk/" "$paramFile"
#     outFile="Li2O_scf.domVec_${i}_groupSymm_test.out"
#     mpirun -n "$SLURM_NTASKS" $exe "$paramFile" > "$outFile"
# done

paramFile="Li2O_scf.prm"
for i in 0; do
    sed -i "s/DOMAIN[[:space:]]*VECTORS[[:space:]]*FILE[[:space:]]*=.*/DOMAIN VECTORS FILE = domainBoundingVectorsCurrent_${i}.chk/" "$paramFile"
    outFile="Li2O_scf.domVec_${i}_test.out"
    mpirun -n "$SLURM_NTASKS" $exe "$paramFile" > "$outFile"
    # sed -i "s/CELL STRESS[[:space:]]*=.*/CELL STRESS = false/" "$paramFile"
    # sed -i "s/ION FORCE[[:space:]]*=.*/ION FORCE = false/" "$paramFile"
done


