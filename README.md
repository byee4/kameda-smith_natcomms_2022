# Characterization of an RNA binding protein interactome reveals a context-specific post-transcriptional landscape of MYC-amplified medulloblastoma

Code for the MSI1 eCLIP processing and annotation in:

> Kameda-Smith MM, Zhu H, Luo EC, Suk Y, Xella A, Yee B, et al. *Nature Communications* 2022;13:7506. https://doi.org/10.1038/s41467-022-35118-3 (PMID 36473869)

Only the eCLIP analysis done by B. Yee is here. RNA-seq, polysome-seq, proteomics, data integration and the wet-lab work were done by co-authors (see "Co-author analyses").

## Data

| Dataset | GEO | Raw FASTQs / SRA | Processed outputs on TSCC |
|---|---|---|---|
| MSI1 eCLIP, SU_MB002 and NSC201cb (6 libraries) | GSE126263 (SRA SRP184542, BioProject PRJNA521417) | GEO/SRA. On TSCC the merged FASTQs (`.../permanent_data/inputs/merged/`, via `temporary_data/`) no longer exist; only lane 1 of the NSC201cb libraries survives in `.../permanent_data/GATK/inputs/`. | `/projects/ps-yeolab3/bay001/michelle_msi_20180420/permanent_data/` (`MSI/results`, `03_IDR`, `02_region_normalization`, `13_bigwigs_redux`, `15_annotations`, `08_motif_analysis`); GEO copies in `permanent_data/GEO/` |
| RNA-seq, shMSI1 vs control SU_MB002 | GSE126337 | GEO/SRA (SRP185353). TSCC has only Michelle's STAR BAMs (`permanent_data/from_michelle_20180516/`, hg19 and hg38) | Not B. Yee's (GEO file is `..._ReadCounts_updatedAnnot_hg38.txt.gz`) |
| Polysome-seq | GSE134597 | GEO/SRA (SRP215807). On TSCC in En-Ching Luo's polysome folder (BAMs, featureCounts) | Not B. Yee's |
| TMT proteomics | none listed | n/a | Not on TSCC |

Paths in the code refer to the original TSCC storage (`/home/bay001/...`, `/projects/ps-yeolab3/bay001/...`). No data is included.

## Contents

| File | Description | Feeds |
|---|---|---|
| `scripts/permanent_data/MSI/ECLIP_MSI_INPUT.yaml` | Manifest for the eCLIP pipeline 0.2.1 (`wf_get_peaks_scatter_pe`, hg19): demultiplex, cutadapt, RepBase filter, STAR, UMI dedup, merge, CLIPper | All eCLIP BAMs and peaks. Methods "eCLIP data processing" (barcodes A01/B06 and X2A/X2B) |
| `notebooks/permanent_data/00_merge_fastqs/merge_fastqs.ipynb` | Concatenates lane 1 and lane 2 FASTQs per library. It globs `temporary_data/inputs/unmerged/`, which held 30 R1 files (15 libraries x 2 lanes) | Merged FASTQs deposited in GEO |
| `scripts/permanent_data/03_IDR/MB002_Msi1.yaml`, `NSC201cb.yaml` | Manifests for the merge_peaks IDR workflow (`eclipidrmergepeaks` 0.0.5, IDR 2.0.2): input-normalize, rank by information content, IDR across replicates, keep -log10 p >= 3 and log2 FC >= 3 | GEO `*_Msi1_reproducible_peaks.bed` (md5 match, 1,271 and 1,382 peaks); Supp Tables 1-2; "1271 and 1382 binding sites" |
| `notebooks/permanent_data/03_IDR/venn_replicate_overlaps.ipynb` | Counts peaks per replicate and in the IDR set (MB002: 1,271 / NSC201cb: 1,382 in the original outputs) | Peak counts in Results |
| `scripts/permanent_data/02_region_normalization/wf_regionbasedenrichment.{MB002,NSC201cb}_Msi1_{AIP_rep1,BIP_rep2}.yaml` | Region-based fold enrichment (`eCLIP_regionnormalize`, workflow version 0.0.2) | GEO `*.broadfeatures_combined.l2fc.tsv` (md5 match for all four) |
| `scripts/permanent_data/13_bigwigs_redux/run_makebigwigfiles.sh` | `makebigwigfiles` on deduplicated BAMs. Globs `inputs/*.bam`; at run time `inputs/` held the 20 BAMs of the Msi1 and Msi2 runs for MB002, HDMB03 and NSC201cb (IP merged.r2 and input r2). Note the script writes `--bw_pos` to `*.norm.neg.bw` and `--bw_neg` to `*.norm.pos.bw`; GEO uses the file names as written | GEO bigWigs (md5 match, 16 of 16 bigWigs in the GEO checksum list) |
| `scripts/permanent_data/08_motif_analysis/run_analyze_motifs.sh` | `analyze_motifs` (clip_analysis_legacy, HOMER) on the reproducible peaks, `--k 6 --nrand 3`; writes the region pickles used below | Fig 2d motif; region sizes for Fig 2c,e (probable, see notes) |
| `scripts/permanent_data/15_annotations/run_annotation.sh` | Peak annotation with Van Nostrand's `annotate_peaks_bedformat_wproxdistal_lncRNA.pl` (script not included, not B. Yee's) | Gene-level peak annotation |
| `notebooks/permanent_data/15_annotations/find_protein_coding_genes.ipynb` | Collapses annotations to gene symbols, protein-coding status, region sizes, shared genes | 551 / 494 bound genes, 110 shared (Results); Supp Tables 3-5 and Fig 2b gene lists |

## Tools and versions

From the BAM `@PG` lines, `Log.out` and the environment, not from names: STAR 2.4.0j, cutadapt 1.14, samtools 1.6 (conda env `eclip-0.2.1`; the Methods say the same). IDR 2.0.2 (`eclipidrmergepeaks-0.0.5`). CLIPper: the installed package is `clipper-0.2.0` and its release version cannot be read from the logs; Methods cite v1.2.1. HOMER version not recorded in the outputs (Methods: v4.9.1). The GEO metadata sheet lists cutadapt 1.9.1, STAR 2.4.0i and samtools 1.4.1; the logs show 1.14, 2.4.0j and 1.6, so the sheet is the one that disagrees.

## Co-author analyses (not included)

| Analysis | Co-author | Code |
|---|---|---|
| RNA-seq limma/TREAT (10,686 transcripts, 1,580 significant), Fig 2f volcano of eCLIP-bound genes | Michelle Kameda-Smith / Singh lab (limma, Methods v3.38.3); plotting by En-Ching Luo | Limma: Not found. Plot: `en-ching_luo/notebooks/msi_michelle/004_RNAseq_eCLIP.ipynb` |
| Peak location tables per region | En-Ching Luo | `en-ching_luo/notebooks/msi_michelle/003_PeakslocationDistribution.ipynb` |
| Motif run on the no-filter peaks (not the GEO peaks) | En-Ching Luo | `en-ching_luo/notebooks/msi_michelle/12_IDR_nofilter_motif/motif.sh` |
| Polysome-seq (11,385 transcripts), polysome/RNA/protein tables | En-Ching Luo | `en-ching_luo/notebooks/msi_michelle/msi_polysome_RNAseq.ipynb`, `msi_polysome_RNAseq-Proteomic.ipynb`, `en-ching_luo/polysome/MSI_polysome/featurecount/featurecount.sh`, `msi_polysome_nospike.yaml`, `RNASEQ_msi_polysome_INPUT.yaml` |
| Fisher's exact test of gene overlap (OR 13.615) | Not stated | Not found |
| TMT proteomics, MaxQuant, PSEA | Singh lab | Not found |
| RRA integration (224 genes), g:Profiler pathways, Circos/Reactome FI | Not stated (Zhu / Reimand, Brown listed as authors) | Not found |
| CMAP, GSEA, KM plots, in vivo and drug experiments | Singh lab and others | Not found |

## Notes

- Notebooks use Python 2.7 kernels; outputs were cleared.
- The first commit has the code as run. It also covered samples not in the paper (HDMB03 Msi1/Msi2, MB002 Msi2, and RBFOX2 / IGF2BP1 controls); the second commit removes them. `run_makebigwigfiles.sh` and `merge_fastqs.ipynb` glob their inputs and so still processed those samples at run time.
- Sample identity: for the published libraries the manifest names and FASTQ names agree. In the as-run manifest, `MB002_Msi2_AIP_rep1` points at the Msi1 FASTQ `MB002-AIP_S2` (the Msi2 library `MB002-Msi2-AIP_S8` exists but is unused). The two BAMs have identical read name, chromosome, position and sequence for all 2,349,320 records. MB002 Msi2 rep1 results are therefore the Msi1 rep1 reads. No published result uses them.
- No surviving code makes the RNA-seq DE numbers. A DESeq2 recheck (`18_rnaseq_redo`) gave 3,508 genes at padj < 0.05, not the 1,580 in the paper (limma), so it was left out.
- Paper text issues: "Genes bound by MSI1 were filtered ... using an -log10IDR < 3 and log2FC (shMSI1/control)>3" (Methods, Triprotocol data integration) reads as -log10 p >= 3 and IP/input log2FC >= 3, which is what the peak files hold. "(Fig. 1e; Supplementary Fig. 4c ...)" in the eCLIP Results points to Fig 1, not Fig 2. The RNA-seq Methods say hg19/GENCODE v19, while the GEO counts file name says hg38.
