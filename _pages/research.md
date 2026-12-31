---
layout: page
permalink: /research/
title: Research
description: Molecular simulation and machine learning for the design of porous materials and membranes for gas separation.
nav: true
nav_order: 1
---

{% comment %}
TODO: add an overview figure at assets/img/research_overview.png, then delete the two "comment" lines around the include below.
{% include figure.liquid loading="eager" path="assets/img/research_overview.png" class="img-fluid rounded z-depth-1" caption="Research overview" %}
{% endcomment %}

Separating chemically similar molecules — CO<sub>2</sub> from flue gas or air, olefins from paraffins, xylene isomers from one another — is among the most energy-intensive tasks in the chemical industry. Nanoporous materials and membranes could do these separations far more efficiently, but the space of candidate materials is enormous and trial-and-error experimentation is slow. I develop computational methods that explain how these materials work at the molecular level and identify the most promising ones at a small fraction of the usual computational cost.

## Current Work

### Mixed-Matrix Membranes for CO<sub>2</sub> Capture

_Postdoctoral project at the [Center for Energy Resources Engineering (CERE)](https://www.cere.dtu.dk/), DTU — "Molecular Design of Novel Materials for Sustainable Technologies" (MoDeST), with [Prof. Ioannis G. Economou](https://orbit.dtu.dk/en/persons/ioannis-economou/)._

Mixed-matrix membranes (MMMs) combine polymers with porous fillers such as metal–organic frameworks (MOFs) and offer a promising route to better membrane-based gas separations. Their performance depends not only on the individual components but also on the structure of the polymer–filler interface: interfacial voids, polymer densification and polymer swelling can strongly affect gas transport and limit gains in permeability and selectivity.

This project addresses these challenges with multiscale molecular modelling and physics-informed machine learning:

- **Atomistic simulation** (molecular dynamics and Monte Carlo) of polymer structure, gas sorption and the interactions between polymer matrix, MOF filler and gas molecules.
- **Coarse-grained modelling** to connect the atomistic picture to larger length and time scales.
- **Machine-learned interatomic potentials** to describe complex interfacial interactions and make computational screening more efficient.

The goal is a systematic understanding of gas transport in MMMs and computational strategies that guide the selection of compatible polymer–MOF combinations, reducing the need for trial-and-error experiments.

## Doctoral Work

### Active Learning for High-Throughput MOF Screening

Simulating every structure in a large MOF database is prohibitively expensive. In an active-learning loop, a surrogate model decides which grand canonical Monte Carlo (GCMC) simulations to run next, balancing exploration against exploitation.

For [ethane/ethylene and propane/propylene separation](https://doi.org/10.1021/acsami.3c14505), we screened about 23,000 hypothetical MOFs and found active learning to be roughly 29 times more efficient than the best supervised machine-learning model at identifying the top materials. For [xylene isomer separation](https://doi.org/10.1021/acs.energyfuels.4c00166), in joint work with Mohd Aqib on a database of 324,426 hypothetical MOFs, active learning needed on average only about 500 multicomponent GCMC simulations to find the most para-xylene-selective framework, whereas supervised machine learning and evolutionary algorithms performed inadequately with the same budget.

<div class="research-figure">
{% include figure.liquid loading="lazy" path="assets/img/publication_preview/daoo2024accelerating.png" class="img-fluid rounded z-depth-1" zoomable=true alt="Workflow comparing active learning and machine learning for screening a MOF database" caption="Active learning identifies the top materials about 29 times more efficiently than supervised machine learning (ACS Appl. Mater. Interfaces, 2024)." %}
</div>

### Data-Efficient and Extrapolative Materials Discovery

Supervised machine-learning models usually need large training sets, which defeats the purpose when every data point is a costly simulation. I developed an [iterative framework for building supervised models](https://doi.org/10.1002/aidi.202500109) aimed at finding the best materials from minimal data: it reduces the training set to 5–10% of the total data while still identifying up to 97 of the 100 best-performing materials. The framework depends only weakly on the choice of model and target property, and was demonstrated for three industrially relevant gas separations across multiple MOF databases.

<div class="research-figure">
{% include figure.liquid loading="lazy" path="assets/img/publication_preview/daoo2026generalized.png" class="img-fluid rounded z-depth-1" zoomable=true alt="Schematic of the iterative machine-learning framework for materials discovery" caption="The iterative framework recovers the top materials that a conventionally trained supervised model misses (Adv. Intell. Discov., 2026)." %}
</div>

### Low-Rank Modelling of Adsorption Isotherms

Adsorption data sets are often incomplete because experiments and simulations are costly. I reformulated adsorption isotherms as an incomplete material–property matrix and showed, using Ar and N<sub>2</sub> adsorption in MOFs, that adsorption across pressures and adsorbates is strongly correlated and therefore has an inherent low-rank structure. A [low-rank modelling framework](https://doi.org/10.1021/acs.langmuir.6c06586) exploits this structure to reconstruct both the shape and the magnitude of isotherms from sparse data, and to use Ar data to help reconstruct N<sub>2</sub> adsorption. At several pressure points it reaches R<sup>2</sup> values comparable to or higher than the Uni-MOF framework.

<div class="research-figure">
{% include figure.liquid loading="lazy" path="assets/img/publication_preview/daoo2026lowrank.png" class="img-fluid rounded z-depth-1" zoomable=true alt="Incomplete adsorption data matrix completed by low-rank modelling" caption="Low-rank modelling completes an incomplete material–property matrix to recover full adsorption isotherms (Langmuir, 2026)." %}
</div>

### Materials for Carbon Capture

With experimental collaborators, I used molecular simulation to understand adsorption in new materials, for example an [amine-decorated MOF for direct air capture of CO<sub>2</sub>](https://doi.org/10.1039/d3dt01455j).

<div class="research-figure">
{% include figure.liquid loading="lazy" path="assets/img/publication_preview/gupta2023amine.png" class="img-fluid rounded z-depth-1" zoomable=true alt="Space-filling view of the amine-decorated MOF and its pore" caption="Amine groups pointing into the pore of the framework (Dalton Trans., 2023)." %}
</div>

## Research Interests

- Computational and data-driven design of metal–organic frameworks for gas separation and storage
- Machine learning and active learning for accelerated materials discovery
- Generalized low-rank models for imputing missing adsorption properties
- Simulation of MOF–polymer interfaces and mixed-matrix membranes
- In silico design of materials for CO<sub>2</sub> capture, hydrogen storage and olefin/paraffin separation
- Machine-learning potentials and high-throughput screening techniques
- Foundation models for accelerated materials discovery
