# Préparation au rapport TAV — 5 TP sélectionnés

> **Consignes rappelées :** 5 TP parmi TP3–TP12, ~5 pages par TP, preuve d'originalité (pas de déroulé linéaire du sujet), partie facultative fortement recommandée.  
> **Date limite :** dimanche 31 mai 2026.

---

## Critères de sélection

| TP | Lignes totales | Exercices complétés | Partie facultative |
|----|---------------|--------------------|--------------------|
| TP3 | 217 | 2/2 | — |
| **TP4** | **348** | **3/3** | **Oui (processus ponctuels avancé)** |
| **TP5** | **713** | **3/3 + variantes** | **Oui (exercice_2_bis/ter, 3_bis)** |
| **TP6** | **263** | **3/3** | **Oui (GVF, ex. 3 = facultatif)** |
| TP7 | 237 | 2/2 | Oui (extension Lab) |
| **TP8** | **241** | **3/3** | **Oui (ROF + filtre Cauchy)** |
| TP9 | 114 | 3/3 | — |
| TP10 | 160 | ~2.5/3 | — |
| **TP11** | **155** | **3/3** | **Proche ex. 4 (BDD + bruit)** |
| TP12 | 179 | 1.5/2 | — |

**TPs retenus : TP4, TP5, TP6, TP8, TP11**

---

---

## TP4 — Détection de flamants roses par processus ponctuels

### Ce qui a été fait

Le problème est de détecter automatiquement N=50 flamants roses dans une photographie aérienne de colonie, en modélisant chaque oiseau par un disque de rayon R=7 pixels. L'image est convertie en espace YCbCr pour travailler sur la luminance seule.

- **Exercice 0** : configuration initiale aléatoire de N disques sans chevauchement (distance entre centres > 2R), calcul du niveau de gris moyen `calcul_I_moyen` pour chaque disque.
- **Exercice 1** : optimisation greedy — on parcourt les N disques en boucle sur q_max=50000 itérations ; pour le disque courant on tire un nouveau candidat aléatoire sans chevauchement et on l'accepte *si et seulement si* son niveau de gris moyen est supérieur. Courbe d'évolution du niveau de gris moyen tracée en temps réel.
- **Exercice 2 (facultatif)** : processus ponctuel de naissance/mort — à chaque itération on tire N_alea ~ Poisson(λ) nouveaux disques, on calcule leur énergie individuelle U_i = 1 - 2/(1+exp(-γ·(I_i/S - 1))), on trie par énergie décroissante, puis on supprime les disques dont ΔU = -U_i - β·nb_recouvrements < 0. Le paramètre λ décroît (λ ← α·λ, α=0.99) pour simuler le refroidissement. Affichage de l'énergie totale U_totale.

### Idées pour enrichir

1. **Recuit simulé sur l'exercice 1** : plutôt que d'accepter seulement les améliorations, introduire un critère de Metropolis-Hastings `exp(-ΔU/T)` avec une température décroissante. Comparer les courbes de convergence greedy vs recuit.
2. **Analyse de sensibilité** : faire varier γ, S et β dans l'exercice 2 et montrer leur influence sur le nombre de disques retenus et la qualité de détection.
3. **Formes elliptiques** : remplacer les disques par des ellipses orientées pour mieux modéliser la silhouette des flamants (ajout de deux paramètres : rapport d'axes et angle).
4. **Comparaison quantitative** : calculer un "taux de détection" en comparant les centres trouvés à un ground truth annoté manuellement ; comparer les deux méthodes sur ce critère.
5. **Visualisation de l'énergie** : superposer sur le même graphe les courbes d'énergie des deux méthodes pour illustrer la différence de comportement.

### Structure du rapport

1. **Introduction** – Problème de détection d'objets, modélisation par processus ponctuel, énergie de configuration.
2. **Modélisation** – Définition du disque, calcul du niveau de gris moyen en YCbCr, énergie individuelle U_i et énergie totale.
3. **Optimisation greedy (Ex. 1)** – Principe, pseudo-code, résultat visuel, courbe de convergence ; discussion : risque de minimum local.
4. **Processus de naissance/mort (Ex. 2)** – Algorithme, paramètres λ/α/β/γ/S, résultats, évolution de U_totale.
5. **Comparaison et discussion** – Convergence, qualité, coût calculatoire ; liens avec le recuit simulé du TP3.
6. **Extension** – Recuit simulé appliqué à l'exercice 1, ou formes elliptiques.

---

---

## TP5 — Restauration d'images (débruitage et inpainting)

### Ce qui a été fait

Deux problèmes classiques de restauration traités dans un cadre variationnel commun : minimiser une fonctionnelle énergie composée d'un terme d'attache aux données et d'un terme de régularisation par Variation Totale (TV).

- **Exercice 1** : débruitage TV — minimiser ‖u - u₀‖² + λ·TV(u) par point fixe. Les opérateurs gradient creux Dx/Dy sont construits avec `spdiags`, la variation totale est rendue différentiable par le paramètre ε=0.01. Testé sur `lena_avec_bruit.bmp` et `cameraman_avec_bruit.tif`. La version `exercice_1.m` gère nativement les images RVB (reshape sur les canaux).
- **Exercice 2** : inpainting par TV — le même point fixe est adapté avec une matrice diagonale D qui vaut 0 sur les pixels à restaurer et 1 sur les pixels connus. Appliqué à `fleur_avec_defaut.png` + `defaut_fleur.png`. Plusieurs variantes (exercice_2_bis, exercice_2_ter) testant différents masques ou paramètres.
- **Exercice 3** : inpainting par rapiéçage — algorithme de frontière : tant que ∂D ≠ ∅, on tire aléatoirement un pixel p de ∂D, on cherche dans une fenêtre (2T+1)×(2T+1) le patch le plus proche d'un voisinage (2t+1)×(2t+1) de p hors D, et on le colle. Appliqué à `randonneur.jpg`. Une variante `exercice_3_bis.m` explore des paramètres différents.

### Idées pour enrichir

1. **Comparaison TV vs filtre gaussien vs filtre bilatéral** : calculer le PSNR et le SSIM de chaque méthode sur l'image cameraman bruité avec σ connu, et tracer les trois images restaurées côte à côte.
2. **Courbe PSNR = f(λ)** pour le débruitage TV : montrer qu'il existe un λ optimal et que s'en éloigner (trop lisse ou trop fidèle au bruit) dégrade la qualité.
3. **Inpainting TV vs rapiéçage** sur le même masque : appliquer les deux méthodes à une image commune et comparer visuellement ; l'une préserve mieux les bords, l'autre les textures.
4. **Influence de ε** dans la TV : montrer que ε grand lisse la TV vers une norme L², ε petit la rapproche de la vraie TV non différentiable.
5. **Taille de patch t et fenêtre T** dans le rapiéçage : analyser la qualité et le temps de calcul en fonction de t ∈ {5,9,15} et T ∈ {30,50,100}.

### Structure du rapport

1. **Introduction** – Modèle variationnel, régularisation TV, vue d'ensemble des deux problèmes.
2. **Débruitage TV (Ex. 1)** – Fonctionnelle, algorithme du point fixe, influence de λ, résultats sur cameraman et Lena couleur.
3. **Inpainting par TV (Ex. 2)** – Adaptation du modèle avec masque D, résultats sur la fleur, comparaison des variantes.
4. **Inpainting par rapiéçage (Ex. 3)** – Algorithme de frontière, distance de patch, résultats sur le randonneur, influence de t et T.
5. **Comparaison et synthèse** – TV adaptée aux zones lisses, rapiéçage aux textures ; liens entre les deux approches.

---

---

## TP6 — Contours actifs (Snakes)

### Ce qui a été fait

Segmentation d'une image IRM de tumeur par un contour déformable (snake) qui minimise une énergie combinant régularisation géométrique et attache aux contours de l'image.

- **Exercice 1** : champ de force externe élémentaire — l'énergie externe E_ext = -‖∇(G_{σ,T} * u)‖² est calculée en convoluant l'image avec un noyau gaussien (`fspecial`+`conv2`), puis en prenant le gradient du résultat. Le champ de force [Fx, Fy] = -∇E_ext est affiché comme un champ de vecteurs (`quiver`).
- **Exercice 2** : snake complet — la matrice A = I + γ(αD₂ - βD₂ᵀD₂) est construite avec `spdiags`, le contour actif est initialisé par clics utilisateur (interpolation spline), et évolue selon x^{k+1} = Ax^k + Bx(x^k, y^k) jusqu'à convergence (critère sur le déplacement relatif).
- **Exercice 3 (facultatif)** : GVF (Gradient Vector Flow) — le champ de force est diffusé par l'équation PDE itérée 300 fois avec μ_GVF=0.2, γ_GVF=0.15 et `del2` pour le laplacien. Cette diffusion permet au champ de "pénétrer" dans les concavités inaccessibles au champ élémentaire.

### Idées pour enrichir

1. **Comparaison visuelle champ élémentaire vs GVF** : afficher côte à côte les deux champs de force sur IRM.png et identifier les zones où le GVF capture mieux la géométrie (notamment les concavités de la tumeur).
2. **Influence de σ** : tester σ ∈ {2, 5, 10} et montrer que σ grand "attire de loin" mais efface les petits contours.
3. **Courbe de convergence** : tracer la norme du déplacement ‖P^{k+1} - P^k‖ en fonction de k pour le snake élémentaire et le snake+GVF.
4. **Segmentation sur coins.png** : le sujet le recommande explicitement ; montrer un résultat propre avec le snake+GVF sur une image plus simple avant IRM.
5. **Rôle de α et β** : annuler successivement α (pas de régularisation longueur) et β (pas de régularisation courbure) et montrer l'explosion du contour dans chaque cas.

### Structure du rapport

1. **Introduction** – Segmentation par contour déformable, énergie de snake (interne + externe).
2. **Champ de force externe (Ex. 1)** – Énergie externe, filtrage gaussien, visualisation sur IRM, effet de σ.
3. **Implémentation du snake (Ex. 2)** – Matrice A, itération matricielle, initialisation, résultats de segmentation.
4. **GVF (Ex. 3)** – Motivation (problème des concavités), équation de diffusion, comparaison avec le champ élémentaire.
5. **Discussion** – Paramètres clés (α, β, γ, σ), limites (initialisation manuelle, topologie fixe), liens avec la segmentation de Markov du TP3.

---

---

## TP8 — Analyse fréquentielle et décomposition cartoon+texture

### Ce qui a été fait

Exploration de la FFT 2D pour partitionner une image dans le domaine fréquentiel, puis décomposition en composantes structurée (cartoon) et oscillante (texture) via le modèle ROF.

- **Exercice 1** : partition spectrale par disque — le spectre 2D est calculé avec `fft2`+`fftshift`, les fréquences sont normalisées (ρ = √(νx²+νy²)), et un masque binaire 1_{ρ≤ν₀} est appliqué. Affichage de l'image originale, filtrée, complémentaire et de leurs spectres logarithmiques.
- **Exercice 1_bis** : partition par filtre Cauchy — φ(ρ) = 1/(1+ρ/ν₀), transition douce sans coupure abrupte, éliminant les artefacts de Gibbs.
- **Exercice 2** : décomposition ROF cartoon+texture — le modèle TV du TP5 est appliqué à `Barbara.png` (image fortement texturée) pour extraire u (partie cartoon, structures lisses) et v = f - u (partie texture, oscillations). L'algorithme du point fixe (rof_step) est implémenté en fonction locale avec construction des opérateurs Dx, Dy creux.

### Idées pour enrichir

1. **Comparaison disque vs Cauchy** : montrer côte à côte les artefacts de Gibbs (anneaux) dans la partition par disque vs la douceur du filtre Cauchy, sur Barbara.
2. **Spectre de puissance de Barbara** : tracer |S(νx,νy)|² en échelle log et identifier les directions de texture (les "rayures" dans le spectre correspondent aux textures périodiques du tissu).
3. **Influence de λ dans ROF** : faire varier λ ∈ {0.02, 0.05, 0.1, 0.3} et montrer que λ petit donne u≈f (tout est "cartoon"), λ grand donne u≈0 (tout est texture).
4. **Débruitage par ROF** : ajouter un bruit gaussien à Barbara, appliquer ROF et comparer le PSNR selon λ ; mettre en perspective avec le débruitage TV du TP5.
5. **Lien filtrage fréquentiel ↔ ROF** : montrer visuellement que v = f - u (ROF) ressemble à la composante haute-fréquence obtenue par filtrage fréquentiel, tout en étant mieux localisée spatialement.

### Structure du rapport

1. **Introduction** – Représentation fréquentielle des images, notion de texture vs structure, lien avec la Variation Totale.
2. **Partition spectrale (Ex. 1 & 1_bis)** – Construction des masques, artefacts de Gibbs, comparaison disque vs Cauchy.
3. **Décomposition ROF cartoon+texture (Ex. 2)** – Modèle, algorithme du point fixe, résultats sur Barbara.
4. **Analyse paramétrique** – Influence de λ, visualisation du spectre de puissance.
5. **Discussion et liens** – Parallèle avec la décomposition fréquentielle ; liens avec le TP5 (débruitage TV) ; limites du modèle ROF (cartoon = lisse, mais pas toujours juste).

---

---

## TP11 — Reconnaissance musicale (Shazam)

### Ce qui a été fait

Implémentation complète d'un système de type Shazam : identification d'un extrait musical à partir d'une empreinte sonore compacte et robuste au bruit.

- **Exercice 1** : calcul des pics spectraux — TFCT avec fenêtre de Hann N=512 et recouvrement 256, ré-échantillonnage à f_e=2·f_max=8kHz. Un pic (m₀,k₀) est retenu si S(m₀,k₀) ≥ max{S(m,k), ε} sur la fenêtre [m₀-η_t/2, m₀+η_t/2] × [k₀-η_f/2, k₀+η_f/2], avec η_t=30, η_f=30, ε=1dB. On détecte ~108 pics pour l'extrait par défaut.
- **Exercice 2** : appariement des pics voisins — pour chaque pic (m_i,k_i), on cherche ses n_v=5 voisins les plus proches en temps (0 < m_j-m_i ≤ δ_t=90) et en fréquence (|k_i-k_j| ≤ δ_f=90). Visualisation avec des segments colorés par ancre. On obtient ~511 paires.
- **Exercice 3** : reconnaissance complète — construction de la BDD (`creation_bdd.m`) par indexation de ~100 morceaux WAV via le triplet (k_i, k_j, m_j-m_i) stocké sur 32 bits. Fonction `recherche_simplifiee` : pour chaque identifiant de l'extrait, on récupère les morceaux correspondants dans la BDD et on retourne le morceau le plus fréquent. Taux ≈92%. Test avec bruit blanc (SNR=1) et bruit de parole.

### Idées pour enrichir

1. **Exercice 4 (facultatif) — recherche avancée** : implémenter `recherche_avancee` qui impose la cohérence temporelle — si l'extrait débute à l'instant t dans le morceau, alors toutes les paires de l'extrait doivent apparaître à l'instant t_i + t dans le morceau. Cela améliore significativement le taux de reconnaissance (potentiellement 100%).
2. **Courbe taux = f(SNR)** : faire varier le SNR ∈ {20, 10, 5, 1, 0} pour le bruit blanc et le bruit de parole, mesurer le taux de reconnaissance à chaque valeur, comparer les deux types de bruit sur le même graphe.
3. **Sensibilité aux paramètres** : tester η_t ∈ {15, 30, 60} et mesurer le compromis nombre de pics / taux de reconnaissance ; idem pour n_v ∈ {3, 5, 10}.
4. **Analyse par genre** : regrouper les morceaux de la BDD par genre (rock, classique, jazz) et mesurer si le taux de reconnaissance varie selon le genre (les musiques très percussives ont des pics plus stables).

### Structure du rapport

1. **Introduction** – Problème de reconnaissance musicale, critères d'une empreinte robuste, principe de Shazam.
2. **Pics spectraux (Ex. 1)** – TFCT, définition des maxima locaux, influence de η_t/η_f/ε, nombre de pics détectés.
3. **Appariement des pics (Ex. 2)** – Définition des paires voisines, paramètres δ_t/δ_f/n_v, visualisation, nombre de paires.
4. **Système de reconnaissance (Ex. 3)** – Indexation (triplet 32 bits), BDD, recherche simplifiée, taux ≈92%, robustesse au bruit.
5. **Extension** – Recherche avancée (cohérence temporelle) et/ou analyse du taux = f(SNR).
