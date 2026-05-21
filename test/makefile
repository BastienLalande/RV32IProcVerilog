# ==========================
# CIBLE : sim
# --------------------------
# Description :
# Compile et simule un fichier de test Verilog avec Icarus Verilog.
# 
# Utilisation :
#    make sim file=<CHEMIN_VERS_VOTRE_FICHIER_TEST>.v
#
# Exemple :
#    make sim file=test/alu_tb.v
#
# Cette cible génère le binaire 'simv' et lance la simulation.
# ==========================
sim:
	@if [ -z "$(file)" ]; then \
		echo "Erreur : veuillez spécifier le fichier à simuler via 'file='"; \
		echo "Exemple : make sim file=test/alu_tb.v"; \
		exit 1; \
	fi; \
	if [ ! -f "$(file)" ]; then \
		echo "Erreur : le fichier '$(file)' n'existe pas."; \
		exit 1; \
	fi
	iverilog -o simv $(file)
	vvp simv