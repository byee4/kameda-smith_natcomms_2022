#!/usr/bin/env bash

FASTA=all.fa

BED=MB002_Msi1_reproducible_peaks.bed

analyze_motifs \
--peaks inputs/${BED} \
--species hg19 \
--k 6 \
--nrand 3 \
--out_pickle_file outputs/${BED}.pickle \
--out_file outputs/${BED}.motifs.svg \
--out_homer_dir outputs/${BED}.motifs_dir \
--genome_fasta inputs/${FASTA}

BED=NSC201cb_Msi1_reproducible_peaks.bed

analyze_motifs \
--peaks inputs/${BED} \
--species hg19 \
--k 6 \
--nrand 3 \
--out_pickle_file outputs/${BED}.pickle \
--out_file outputs/${BED}.motifs.svg \
--out_homer_dir outputs/${BED}.motifs_dir \
--genome_fasta inputs/${FASTA}
