#!/bin/bash

for BAM in $( ls inputs/*.bam ); do
    PREFIX=$(echo "${BAM%.*}")
	makebigwigfiles \
	--bam ${PREFIX}.bam \
	--bw_pos ${PREFIX}.norm.neg.bw \
	--bw_neg ${PREFIX}.norm.pos.bw \
	--genome inputs/hg19.chrom.sizes
done