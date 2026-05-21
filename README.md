# RV32IProcVerilog

Ce projet présente la conception et la réalisation d’un processeur RISC-V 32 bits, basé sur le design open-source publié sur [bitspinner.com](https://bitspinner.com/). Le design original du cœur, ainsi que la démarche d’implémentation pas-à-pas, sont issus du site bitspinner.com et adaptés ici à des fins pédagogiques et expérimentales. Merci à leur équipe pour leur publication détaillée.

## Introduction

Ce dépôt a pour but d’illustrer les étapes de développement d’un processeur RISC-V RV32I en Verilog. Vous trouverez la construction détaillée de chaque module, de l’architecture initiale à l’intégration complète du CPU, permettant l’exécution de programmes compilés en C via GCC.

## À propos du processeur

Le cœur implémenté suit strictement l’architecture RISC-V 32 bits dite "RV32I", en version monocycle (toutes les instructions s’exécutent en un cycle d’horloge). Cela en fait une architecture de base idéale pour la compréhension et l’expérimentation. La microarchitecture correspond au schéma de référence disponible sur bitspinner.com, et illustre les principaux blocs fonctionnels : unité de contrôle, mémoire, banc de registres, ALU, etc.

## Introduction au RISC-V

Pour approfondir, n’hésitez pas à consulter la [spécification officielle RISC-V](https://riscv.org/technical/specifications/) (Volume 1, Unprivileged). Le set d’instructions RV32I, que nous implémentons ici, est restreint (moins de 30 pages dans la spec) et permet de saisir l’essentiel du fonctionnement d’un processeur moderne, sans se perdre dans la complexité.

Points clés sur l’ISA RISC-V :
- **Architecture RISC :** Instructions simples à exécuter rapidement, favorisant la compacité, la rapidité et la mise en pipeline, contrairement aux architectures CISC plus complexes.
- **Load/Store :** Toutes les opérations mémoire passent par des instructions dédiées pour la lecture/écriture depuis/vers les registres généraux.
- **Modularité :** Base obligatoire (RV32I) + jeux d’extensions facultatifs (M=Multiplication, F=Flottant, A=Atomique, V=Vectoriel, etc.).
- **Registres :** 32 registres généraux + un registre spécial, le Compteur de Programme (PC), qui pointe vers l’instruction courante.

N’hésitez pas à explorer le code, à expérimenter et à vous référer à la documentation bitspinner pour plus de détails sur les choix d’implémentation.
