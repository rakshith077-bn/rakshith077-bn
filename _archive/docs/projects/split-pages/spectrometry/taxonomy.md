title: Taxonomic proximity

<nav class="subnav"><a href="../">Overview</a><a href="../preprocessing/">Preprocessing</a><a href="../taxonomy/" aria-current="page">Taxonomic proximity</a></nav>

The closer two species are taxonomically, the more alike their MALDI-TOF spectra, and the harder their combined fingerprints are to separate. Two cases show both ends.

## Hard to separate: *Bacillus cereus* and *B. thuringiensis*

Both belong to the genus *Bacillus* and are extremely close. Genetic evidence suggests *B. anthracis*, *B. cereus* and *B. thuringiensis* may be one species: the only established difference between *B. cereus* and *B. thuringiensis* is the genes for insecticidal toxins, usually carried on plasmids. If those plasmids are lost, *B. thuringiensis* can no longer be told apart from *B. cereus*.

## Easier: *Clostridium difficile* and *C. glycolicum*

Same genus, but distinct metabolic and protein profiles, so their spectra separate well.

## Binarization: *Shigella* and *E. coli*

Binarizing the most prominent peaks showed that the *Shigella* species (*S. boydii*, *S. flexneri*, *S. sonnei*) sit very close to *Escherichia coli*. Some *Shigella* strains are often treated as a variant of *Escherichia*, and the two share so many proteins that their spectral profiles overlap.

This matters clinically. *Shigella* is told apart from *E. coli* by pathogenicity, physiology (it doesn't ferment lactose or decarboxylate lysine) and serology, in four serogroups: A (*S. dysenteriae*, 12 serotypes), B (*S. flexneri*, 6), C (*S. boydii*, 18) and D (*S. sonnei*, 1). Yet 16S rRNA sequencing and MALDI-TOF MS can't separate them, and *Shigella*-like enteroinvasive *E. coli* causes the same dysentery. Because antimicrobial resistance changes with serogroup, correct identification decides the right treatment.

## Clustering the species

Species were clustered hierarchically with complete linkage over Euclidean distance. The distance between clusters $r$ and $s$, with centroids $\bar{x}_r, \bar{x}_s$ and sizes $n_r, n_s$, is

$$
d^2(r, s) = \frac{2 n_r n_s}{n_r + n_s} \lVert \bar{x}_r - \bar{x}_s \rVert_2^2
$$

The resulting dendrogram groups species by spectral similarity, and those groups track taxonomic proximity.
