# pumpkin-ptero

Image Docker de base pour faire tourner le serveur Minecraft **Pumpkin** dans [Pterodactyl](https://pterodactyl.io/).

L'image est basée sur **Ubuntu 26.04** (glibc 2.43, requis par Pumpkin) et contient uniquement les prérequis système. Elle **ne contient pas** le binaire Pumpkin : celui-ci est téléchargé par l'egg Pterodactyl dans `/home/container`.

## Image

```
ghcr.io/<propriétaire>/pumpkin-ptero:latest
```

## Utilisation dans Pterodactyl

1. Dans l'egg Pterodactyl, utilisez l'image Docker :
   `ghcr.io/<propriétaire>/pumpkin-ptero:latest`
2. Configurez la variable `STARTUP` (ou l'option de démarrage du serveur), par exemple :
   ```
   ./pumpkin
   ```
3. L'egg se charge de télécharger Pumpkin dans `/home/container`, où l'image démarre avec l'utilisateur `container`.

## Build et publication

Le workflow GitHub Actions (`.github/workflows/build.yml`) construit l'image pour `linux/amd64` et la publie sur GHCR à chaque push sur `main` (ou manuellement via `workflow_dispatch`).

Pour builder localement :

```bash
docker build -t pumpkin-ptero:latest .
```
