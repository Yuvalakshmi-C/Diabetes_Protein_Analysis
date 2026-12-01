# Computational Analysis of Diabetes-Associated Proteins

## Project Overview
This project performs computational physicochemical analysis of five diabetes-associated proteins using R programming.

## Objectives
- Analyze protein sequences.
- Calculate protein length.
- Calculate molecular weight.
- Calculate theoretical isoelectric point (pI).
- Calculate GRAVY hydrophobicity.
- Visualize and compare protein properties.

## Proteins Analyzed
| Protein | Full Name |
|---|---|
| GCK | Glucokinase |
| IAPP | Islet Amyloid Polypeptide |
| INS | Insulin |
| INSR | Insulin Receptor |
| SLC2A4 | Glucose Transporter 4 (GLUT4) |

## Methodology
1. Protein sequences were collected in FASTA format.
2. Physicochemical properties were calculated.
3. Results were compiled into a CSV file.
4. Comparative graphs were generated using R and ggplot2.

## Parameters Analyzed
- Protein length (amino acid residues)
- Molecular weight (Da)
- Theoretical isoelectric point (pI)
- GRAVY score

## Results
Four comparative graphs were generated:
- Protein length comparison
- Molecular weight comparison
- Theoretical pI comparison
- GRAVY comparison

The calculated results are available in `results/Diabetes_Analysis.csv`.

## Tools Used
- R
- RStudio
- ggplot2

## Repository Structure
- `DATA/` – Protein FASTA sequences
- `SCRIPT/` – R analysis script
- `results/` – CSV analysis results
- `plots/` – Graphical visualizations

## Conclusion
This project demonstrates the use of R programming for computational analysis and visualization of physicochemical properties of diabetes-associated proteins.

## Disclaimer
This is an educational computational bioinformatics project. The analysis alone does not establish clinical significance or causation in diabetes.
