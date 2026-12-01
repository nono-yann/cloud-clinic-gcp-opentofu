# Copier ce fichier en tp-vars.sh, remplacer VOTRE_PROJECT_ID, puis : source tp-vars.sh
export PROJECT_ID="VOTRE_PROJECT_ID"
export REGION="europe-west1"
export REPOSITORY="cloud-clinic"
export IMAGE_NAME="cloud-clinic"
export SERVICE="cloud-clinic-manual"
export REGISTRY="$REGION-docker.pkg.dev"
export IMAGE_TAG="$REGISTRY/$PROJECT_ID/$REPOSITORY/$IMAGE_NAME:s3"
