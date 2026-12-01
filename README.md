# Cloud Clinic — de l'API locale à Cloud Run avec OpenTofu

Projet réalisé dans le cadre du cours **Cloud Computing (M1, ESEO)** : une API FastAPI conteneurisée, publiée dans Artifact Registry, déployée sur **Google Cloud Run** à la main, puis reproduite, corrigée et détruite en **Infrastructure as Code** avec **OpenTofu**.

## Stack

`Python 3.12` · `FastAPI` · `Docker` · `Google Cloud Run` · `Artifact Registry` · `gcloud CLI` · `OpenTofu` (provider `hashicorp/google` 7.x) · `Git Bash`

## Architecture

## Ce qui a été démontré

| Étape | Preuve |
|---|---|
| Image testée en local | `HTTP 200` sur `/health`, variables lues par `/info` |
| Publication | image poussée et référencée par **digest `sha256`** (immuable), pas par tag |
| Déploiement Cloud Run | URL HTTPS stable, nouvelle **révision** à chaque changement de configuration |
| Infrastructure as Code | `tofu plan` relu avant `apply`, puis second plan vide (**idempotence**) |
| Dérive | modification manuelle dans la console **détectée** par `tofu plan` et **corrigée** par `apply` |
| Nettoyage | `tofu destroy` + suppression des ressources créées hors de l'état, URL en `404` |

## Structure

## Lancer en local

```bash
docker build -t cloud-clinic:s3 .
docker run --rm -p 8080:8080 -e APP_ENV=local -e APP_VERSION=s3 cloud-clinic:s3
curl -i http://localhost:8080/health
```

## Déployer avec OpenTofu

Prérequis : un projet Google Cloud avec facturation, `gcloud auth application-default login`, et l'image publiée dans Artifact Registry.

```bash
cd infra
cp terraform.tfvars.example terraform.tfvars   # renseigner le projet et le digest
tofu init
tofu plan -out=cloud-clinic.tfplan
tofu apply cloud-clinic.tfplan
tofu destroy                                   # nettoyage
```

## Points retenus

- Un **registre stocke** une image, seul un **service l'exécute** (Cloud Run fournit CPU, mémoire, URL et IAM).
- Déployer **par digest** garantit de déployer exactement l'image testée.
- L'URL appartient au **service**, pas à la **révision** : elle reste stable d'un déploiement à l'autre.
- OpenTofu ne gère que ce qui est **dans son état** : le dépôt et l'image créés à la main survivent à `tofu destroy`.
- Sécurité : `allUsers` uniquement pour cette démo sans données ; l'état, les plans et les identifiants ne sont jamais versionnés.
