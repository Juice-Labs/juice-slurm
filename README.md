# Slurm

This SLURM plugin streamlines the integration of jobs running within your SLURM cluster by matching them with Juice Agents running outside the cluster.

The plugin consists of two parts:

## The Spank Plugin
The plugin exposes Juice options to the slurm user and sets up required settings that are sent to the Prolog scripts for scheduling.

## The Prolog and Epilog Scripts
The Prolog script is responsible for assigning GPUs to the SLURM task. It takes the GPU requests, communicates with the Juice controller and reserves the GPUs for the task. It then exports a data file that the SLURM task uses to run the remote GPUs. If the required GPU resources could not be found, the job will be requeued and tried later.

The Epilog script releases the GPUs when the Job is complete.

# Set up

## Download and Compile
1. Download the Spank plugin and Slurm hooks from this repository.
2. Use `make` to build the plugin with the version of Slurm you intend to use.
   
```bash
cd spank-plugin
make
```

## Configure the plugin - all nodes
1. Add the `juice.so` file to your slurm nodes and configure it in the slurm `plugstack.conf` with two arguments, the path to your juice binary and a directory for shared state. These paths needs to be accessible on all nodes in the SLURM cluster.

**plugstack.conf**:
```
juice.so /opt/juice/juice /opt/juice/.data
```

## Configure the Prolog and Epilog Scripts - slurmctld

The Prolog script requires a Juice M2M Token to communicate with the Juice Controller. For more details on how to create this token see [M2M Tokens](https://juice-labs.github.io/juice-docs/docs/juice/user-guide/cli-app/m2m-tokens).

Copy the 4 files in the `slurm-hooks` directory to your slurmctld node. Add your M2M Token to the the juice-config.sh file and then update your slurmctld to invoke the Prolog and Epliog scripts.

**slurm.conf**:
```
PrologSlurmctld=/hooks/juice-prolog.sh
EpilogSlurmctld=/hooks/juice-epilog.sh
```

# Usage

To run a job in using juice the pool to be used must be specified on the SLURM command-line when running `sbatch` or `srun`

Example:
```bash
srun --juice-pool=test hostname -A
```

By default Juice will assign you a single GPU, but you can request additional GPUs by specifying the gpu-count parameter
```bash
srun --juice-pool=test --juice-gpu-count=2 hostname -A
```

**NOTE:**
You cannot use GPUs from multiple agents, there must be a Juice Agent in the organization that has the required number of GPUs or more.
