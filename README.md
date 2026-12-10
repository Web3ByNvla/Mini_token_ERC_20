# MiniToken (`MINI`) — Projet Token ERC-20 (Foundry)

Un projet minimal et prêt à l'emploi pour créer, tester et déployer un token fongible **ERC-20** en **Solidity** (`^0.8.24`) avec les contrats **OpenZeppelin** et **Foundry**.

## Fonctionnalités

- **Standard ERC-20** (`ERC20`) : transferts, approbations (`approve`, `transferFrom`), soldes (`balanceOf`) et 18 décimales par défaut.
- **Supply initial** : émission d'un supply initial (par défaut `1_000_000` tokens entiers, soit `1_000_000 * 10**18` unités) attribué au propriétaire initial lors du déploiement.
- **Mint contrôlé** (`Ownable`) : fonction `mint(address to, uint256 amount)` réservée au propriétaire du contrat.
- **Burn** (`ERC20Burnable`) : chaque détenteur peut brûler ses propres tokens (`burn`) ou des tokens approuvés (`burnFrom`).

## Structure du projet

```text
mini-token-erc20/
├── README.md
├── foundry.toml
├── script/
│   └── DeployMiniToken.s.sol
├── src/
│   └── MiniToken.sol
└── test/
    └── MiniToken.t.sol
```

## Prérequis

- [Foundry](https://book.getfoundry.sh/getting-started/installation) (`forge` et `anvil` installés)
- Dépendance OpenZeppelin (`@openzeppelin/contracts`)

## Installation

Si vous extrayez cette archive dans un nouveau dossier, installez la bibliothèque OpenZeppelin :

```bash
forge install OpenZeppelin/openzeppelin-contracts --no-commit
```

Vérifiez que `foundry.toml` contient bien le remapping :

```toml
[profile.default]
src = "src"
out = "out"
libs = ["lib"]
remappings = ["@openzeppelin/contracts/=lib/openzeppelin-contracts/contracts/"]
```

## Exécuter les tests

```bash
forge test -vv
```

## Déploiement en local (Anvil)

1. Lancez un nœud local dans un terminal :

```bash
anvil
```

2. Déployez le contrat dans un second terminal (en utilisant l'une des clés privées de test affichées par Anvil) :

```bash
PRIVATE_KEY=0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
forge script script/DeployMiniToken.s.sol:DeployMiniToken \
  --rpc-url http://127.0.0.1:8545 \
  --broadcast
```

## Avertissement sécurité

- Ne jamais exposer une vraie clé privée en clair dans une commande shell, un fichier `.env` non ignoré ou un dépôt Git.
- Testez toujours vos smart contracts sur un réseau local ou un *testnet* (comme Sepolia) et réalisez un audit avant tout déploiement en production avec de vrais fonds.
# Mini_token_ERC_20
