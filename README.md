# EscapeIUT-CTF

**EscapeIUT-CTF** est un escape game hybride mêlant **défis cybersécurité physiques** et **jeu 2D Godot**. Réalisé pour les **JPO IUT**, il initie lycéens et étudiants aux fondamentaux CTF dans un univers "royaume magique".

**Objectif** : Résoudre les 6 challenges (Wireshark, Metasploitable, Stégano, Python, Crochetage, Réseau) et valider les tokens dans le jeu Godot pour progression narrative. **Crochetage obligatoire** pour salle finale.

## ⚡ Fonctionnalités

- **6 challenges CTF** : Wireshark, exploitation, stéganographie, debug Python, crochetage, netcat
- **Univers immersif** : lore "magiciens du royaume"
- **Hybride physique/virtuel** : tokens IRL → validation Godot
- **Plug & play JPO** : VMs snapshots, challenges autonomes
- **Tous niveaux** : indices détaillés, difficulté progressive

## 💻 Installation / Lancement

### **Prérequis**
```
- Godot Engine 4.x (jeu 2D)
- VirtualBox / VMware (VMs CTF)
- Serrure entraînement + boîte 3D (crochetage)
- Câbles RJ45 droit et croisé (challenge final)
```

### ** Jeu Godot**
```bash
git clone https://github.com/[ton-user]/EscapeIUT-CTF.git
cd EscapeIUT-CTF/godot/
godot --path .
```

### ** VMs & Challenges**
```
📁 challenges/
├── wireshark/          # capture_magiciens_root.pcap
├── metasploitable/     # 2 VMs snapshots prêts
├── stegano/           # RT_Steg.jpg + guide
├── python_xor/        # script_bugge.py
├── lockpicking/       # guide.pdf + boîte_3D.stl + outils de crochetage 
└── final_reseau/      # send_flag.py + 5_indices.pdf
```

### ** Challenges physiques**
```
Crochetage : Imprimer boîte_3D.stl (PET recommandé)
Final : Câble RJ45 droit + config 10.0.0.60/24
```

## 🎮 Comment jouer

1. **Lancer jeu Godot** → explorer salle virtuelle
2. **Choisir challenge libre** (5/6 accessibles)
3. **Résoudre IRL** → récupérer **token unique**
4. **Valider dans Godot** → progression narrative
5. **Crochetage obligatoire** → salle finale
6. **Challenge réseau final** → flag ultime `IUT{1Ut_N4ncy_Brabois}`


## 🛠️ Scripts inclus

```bash
# challenges/run_all.sh     # Lance tous challenges
# challenges/wireshark/run.sh  # PCAP + Wireshark
# final_reseau/send_flag.py   # Émetteur flag auto
```

## 📖 Lore & Énoncés
Tous challenges intégrés dans univers **"royaume magique"** :
- Magiciens complotant (Wireshark Telnet)
- Roi Sombre backdoor (Metasploitable)
- Sortilèges cachés (Stégano)


## 🚀 Déployé JPO IUT Brabois R&T 2026
**Prêt pour 20+ joueurs simultanés**, 45-60 min par session.

***

**⭐ Star ce repo si tu as aimé !**  
**Contribuez** : nouveaux challenges, assets Godot, traductions.