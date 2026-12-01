library(seqinr)
library(ggplot2)
library(dplyr)

data_folder<-"DATA"
fasta_files<-list.files(
  path=data_folder,
  pattern="\\.fasta$",
  full.names=TRUE
)

print(fasta_files)

protein_sequences<-lapply(
  fasta_files,
  function(file){
    read.fasta(
      file=file,
      seqtype="AA",
      as.string=TRUE
    )
  }
)

protein_length<-sapply(
  protein_sequences,
  function(seq){
    nchar(seq[[1]])
    }
  )

print(protein_length)

protein_weight<-sapply(
  protein_sequences,
  function(seq){
    mw(seq[[1]])
    }
  )

print(protein_weight)

protein_pI<-sapply(
  protein_sequences,
  function(seq){
    Peptides::pI(seq[[1]])
    }
  )
print(protein_pI)


protein_gravy<-sapply(
  protein_sequences,
  function(seq){
    Peptides::hydrophobicity(
      seq[[1]],
      scale="KyteDoolittle"
      )
    }
  )
print(protein_gravy)

protein_names<-tools::file_path_sans_ext(
  basename(fasta_files))
results<-data.frame(
  Protein=protein_names,
  Length=as.numeric(protein_length),
  Molecular_Weight_Da=as.numeric(protein_weight),
  Theoretical_pI=as.numeric(protein_pI),
  GRAVY=as.numeric(protein_gravy))


dir.create("plots",showWarnings = FALSE)
library(ggplot2)

length_plot <- ggplot(
  results,
  aes(x = Protein, y = Length, fill = Protein)
) +
  geom_col() +
  labs(
    title = "Length Comparison of Diabetes-Associated Proteins",
    x = "Protein",
    y = "Length (Amino Acid Residues)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(length_plot)

ggsave(
  "plots/Protein_Length_Comparison.png",
  plot = length_plot,
  width = 8,
  height = 5,
  dpi = 300
)


library(ggplot2)

weight_plot <- ggplot(
  results,
  aes(x = Protein, y = Molecular_Weight_Da, fill = Protein)
) +
  geom_col() +
  labs(
    title = "Molecular Weight Comparison of Diabetes-Associated Proteins",
    x = "Protein",
    y = "Molecular Weight (Da)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(weight_plot)

ggsave(
  "plots/Molecular_Weight_Comparison.png",
  plot = weight_plot,
  width = 8,
  height = 5,
  dpi = 300
)
file.exists("plots/Molecular_Weight_Comparison.png")


library(ggplot2)

pI_plot <- ggplot(
  results,
  aes(x = Protein, y = Theoretical_pI, fill = Protein)
) +
  geom_col() +
  labs(
    title = "Theoretical pI Comparison of Diabetes-Associated Proteins",
    x = "Protein",
    y = "Theoretical Isoelectric Point (pI)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(pI_plot)

ggsave(
  "plots/Theoretical_pI_Comparison.png",
  plot = pI_plot,
  width = 8,
  height = 5,
  dpi = 300
)
file.exists("plots/Theoretical_pI_Comparison.png")



library(ggplot2)

gravy_plot <- ggplot(
  results,
  aes(x = Protein, y = GRAVY, fill = Protein)
) +
  geom_col() +
  labs(
    title = "Hydrophobicity Comparison of Diabetes-Associated Proteins",
    x = "Protein",
    y = "GRAVY Score"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(gravy_plot)
ggsave(
  "plots/GRAVY_Comparison.png",
  plot = gravy_plot,
  width = 8,
  height = 5,
  dpi = 300
)

file.exists("plots/GRAVY_Comparison.png")











