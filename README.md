# LogiGame_Project

Projet VHDL : microcontroleur simple + jeu LogiGame FPGA ARTY + variante LFSR generee par logique type microcontroleur.

## Structure

- `microcontroleur/src/` : sources VHDL du microcontroleur.
- `tb_microcontroleur/tb_src/` : testbenchs du microcontroleur.
- `jeu/src/` : sources VHDL du jeu.
- `tb_jeu/tb_src/` : testbenchs du jeu.
- `tb_microcontroleur/scripts/` et `tb_jeu/scripts/` : scripts GHDL.
- `results/` : sorties de simulation `.ghw`.

## Simulation microcontroleur

```bash
cd LogiGame_Project
bash tb_microcontroleur/scripts/run_micro.sh
```

Observer les fichiers `.ghw` avec :

```bash
gtkwave tb_microcontroleur/results/tb_alu.ghw
```

## Simulation jeu

```bash
cd LogiGame_Project
bash tb_jeu/scripts/run_jeu.sh
```

Observer par exemple :

```bash
gtkwave tb_jeu/results/tb_lfsr4_mcu.ghw
```

## Vivado

1. Creer un projet RTL.
2. Ajouter les fichiers de `microcontroleur/src` ou `jeu/src` comme Design Sources.
3. Ajouter les fichiers `tb_*` comme Simulation Sources.
4. Lancer Run Simulation > Run Behavioral Simulation.
5. Verifier les signaux et les messages `assert/report`.

## Modules principaux

### Microcontroleur

- `alu.vhd` : operations logiques/arithmetic signees.
- `register_buffer.vhd` : registre synchrone avec reset asynchrone.
- `cache_memory.vhd` : petites memoires internes.
- `instruction_memory.vhd` : ROM d'instructions simplifiee.
- `datapath.vhd` : chemin de donnees.
- `control_unit.vhd` : FSM de controle.
- `microcontroller_core.vhd` : assemblage datapath + controle.
- `microcontroller_top_arty.vhd` : top pour carte.

### Jeu

- `lfsr4.vhd` : LFSR 4 bits.
- `difficulty_timer.vhd` : timer avec generique d'acceleration simulation.
- `score_counter.vhd` : compteur de score.
- `response_checker.vhd` : verification des boutons.
- `game_controller.vhd` : FSM du jeu.
- `logigame_top_arty.vhd` : integration FPGA.
- `lfsr4_mcu.vhd` : LFSR recode avec operations XOR/masquage/decalage.
- `logigame_top_arty_mcu.vhd` : integration avec version MCU.

## Limitations importantes

- Les contraintes XDC ne sont pas fournies car elles dependent du mapping exact de la carte ARTY utilisee.
- Le coeur microcontroleur est volontairement simple et pedagogique.
- Il faut verifier la sequence LFSR selon la convention de decalage attendue par l'enseignant. Ici le decalage est `reg_q(2 downto 0) & feedback` avec feedback `bit3 xor bit2`.

## Validation attendue

Chaque testbench doit afficher un message de fin OK si les assertions passent.
