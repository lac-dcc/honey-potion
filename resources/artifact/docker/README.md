# Reproducing Honey Potion Results via Docker

This folder contains a [Dockerfile](Dockerfile) to reproduce all the experiments in the Honey Potion artifact.
To create a docker image out of this docker file, you can run the following commands:

```bash
# Clone the Honey Potion repository:
#
git clone https://github.com/lac-dcc/honey-potion.git
# Move to where the Docker file is located:
#
cd honey-potion/resources/artifact/docker/
# Build the image. This step takes about twenty minutes:
#
docker build -t docker-artifact -f Dockerfile .
# Run RQ1: takes about 10 seconds
#
docker run --rm docker-artifact bash rq1.sh
# Run RQ2: takes about 30 seconds
#
docker run --rm docker-artifact bash rq2.sh
# Run RQ4: takes about 30 seconds
#
docker run --rm docker-artifact bash rq4.sh
# Run RQ5: takes about 30 seconds
#
docker run --rm docker-artifact bash rq5.sh
```

After running each research question, you should get the following outputs:

* [RQ1](../expected_outputs/output_rq1.txt).
* [RQ2](../expected_outputs/output_rq2.txt).
* [RQ4](../expected_outputs/output_rq4.txt).
* [RQ5](../expected_outputs/output_rq5.txt).

You might get a warning related to the character encoding of the Erlang VM, but this warning is not important to run experiments in this artifact:

```
Warning: the VM is running with native name encoding of latin1, which may cause Elixir to malfunction as it expects utf8. Please ensure your locale is set to UTF-8 (which can be verified by running "locale" in your shell)
```

## Running the eBPF programs

To reproduce RQ3, it is necessary to run the eBPF programs with profiling enabled.
We explain how to do it [here](../rq3).
In this case, you must compile them outside docker, following our [setup guide](../).
But, if all that you want is simply run the programs within Docker, then you should invoke Docker with sudo privileges, as follows:

```
docker run --rm -ti \
    -e BPF_IMAGE=docker-artifact \
    -v /var/run/docker.sock:/var/run/docker.sock \
    ghcr.io/hemslo/docker-bpf:latest \
    bash
```

Then, you can run the programs as usual (but there will be no profiling!)

```
# Compile everything, e.g., using rq2.sh:
#
root@docker:/honey-potion/artifact# bash rq2.sh 
#
# Run any of the programs:
#
root@docker:/honey-potion/artifact# sudo ../examples/lib/bin/CountSysCalls 
```