# SwagLabs
Projet de formation QA Automation avec Robot Framework

# Robot_Formation_SwagLabs

Projet de formation Robot Framework basé sur le site Swag Labs : https://www.saucedemo.com/

## Architecture retenue

On conserve volontairement l'architecture simple déjà utilisée dans le projet Google :

```text
Robot_Formation_SwagLabs/
├── .env                  # paramètres du projet
├── requirements.txt
├── resources/
│   ├── keywords.robot    # mots-clés réutilisables + SeleniumLibrary
│   └── variables.py      # lecture du fichier .env
├── tests/
│   ├── test_auth.robot
│   ├── test_catalogue.robot
│   ├── test_panier.robot
│   └── test_commande.robot
└── results/              # rapports générés à l'exécution
```

Pas de dossiers `pages/`, `suites/` ou `standards_functions/` : les mots-clés restent dans `resources/keywords.robot`, comme dans le projet Google.

## Installation Windows 11

Ouvre le terminal dans le dossier du projet.

### 1. Créer l'environnement virtuel

```powershell
python -m venv venv
```

### 2. Activer l'environnement virtuel

```powershell
.\venv\Scripts\Activate.ps1
```

### 3. Mettre à jour pip et installer les dépendances

```powershell
python -m pip install --upgrade pip
pip install -r requirements.txt
```

### 4. Créer le fichier `.env`

À la racine du projet, crée un fichier nommé `.env` avec les paramètres suivants :

```env
URL=https://www.saucedemo.com/
BROWSER=chrome
STANDARD_USER=standard_user
LOCKED_USER=locked_out_user
PASSWORD=secret_sauce
FIRST_NAME=Test
LAST_NAME=Robot
POSTAL_CODE=44000
```

Ces identifiants sont ceux de démonstration de Swag Labs. Ne mets jamais de vrais mots de passe dans Git.

**Si l'activation PowerShell est bloquée**, tu peux installer les dépendances directement avec :

```powershell
.\venv\Scripts\python.exe -m pip install -r requirements.txt
```

## Exécution des tests

Depuis la racine du projet, avec l'environnement virtuel activé :

### Exécuter tous les tests

```powershell
robot -d results tests
```

### Exécuter un fichier spécifique

```powershell
robot -d results tests/test_auth.robot
```

```powershell
robot -d results tests/test_catalogue.robot
```

```powershell
robot -d results tests/test_panier.robot
```

```powershell
robot -d results tests/test_commande.robot
```

Google Chrome doit être installé sur la machine.

## Rapports générés

Après l'exécution, les rapports sont disponibles dans le dossier `results/` :

- `report.html` : rapport global des tests.
- `log.html` : journal détaillé de l'exécution.
- `output.xml` : résultats au format XML.

## Contenu des 11 tests

**Authentification (`test_auth.robot`)**
1. Affichage de la page de connexion.
2. Connexion avec champs vides.
3. Identifiants incorrects.
4. Utilisateur bloqué.
5. Connexion réussie.
6. Déconnexion.

**Catalogue (`test_catalogue.robot`)**
7. Affichage du catalogue.
8. Tri A-Z.

**Panier (`test_panier.robot`)**
9. Ajout d'un produit au panier.
10. Ajout de deux produits et suppression d'un produit.

**Commande (`test_commande.robot`)**
11. Passage d'une commande complète.

## Exercices supplémentaires

- Ajouter le test du champ mot de passe vide.
- Vérifier le prix et le nom d'un produit.
- Tester les autres options de tri.
- Vérifier le badge du panier.
- Tester le formulaire de commande avec un code postal vide.
- Ajouter un test de navigation directe vers le panier.
- Ajouter Git puis une pipeline GitHub Actions dans une étape ultérieure.

## Configuration technique

- `resources/variables.py` utilise `python-dotenv` pour charger les paramètres du fichier `.env`.
- `resources/keywords.robot` importe `variables.py` pour rendre les variables accessibles aux mots-clés.
- Les fichiers de tests utilisent les ressources et variables nécessaires.
- Le projet utilise Robot Framework, SeleniumLibrary et Selenium Manager pour la gestion du pilote du navigateur.