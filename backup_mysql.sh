#!/bin/bash
# Variables de configuration
DB_USER="root"
DB_PASS="votre_mot_de_passe"
DB_NAME="shop_db"
BACKUP_DIR="/var/backups/mysql"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/${DB_NAME}_${DATE}.sql.gz"

# Création du répertoire de sauvegarde s'il n'existe pas
mkdir -p ${BACKUP_DIR}

# Exécution de la sauvegarde compressée
mysqldump -u ${DB_USER} -p${DB_PASS} --single-transaction ${DB_NAME} | gzip > ${BACKUP_FILE}

# Vérification du statut de la commande
if [ $? -eq 0 ]; then
    echo "Sauvegarde réussie : ${BACKUP_FILE}"
    # Optionnel : Supprimer les sauvegardes de plus de 7 jours
    find ${BACKUP_DIR} -name "${DB_NAME}_*.sql.gz" -mtime +7 -delete
else
    echo "Échec de la sauvegarde" >&2
    exit 1
fi