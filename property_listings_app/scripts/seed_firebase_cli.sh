#!/bin/bash

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Load environment
if [ -f ".env" ]; then
    export $(cat .env | grep -v '^#' | xargs)
fi

check_firebase_cli() {
    if ! command -v firebase &> /dev/null; then
        print_error "Firebase CLI not installed"
        exit 1
    fi
}

export_data() {
    print_status "Exporting Firestore data..."
    gcloud firestore export gs://$EXPORT_BUCKET/export-$(date +%Y%m%d-%H%M%S) \
        --project=$FIREBASE_PROJECT_ID
    print_status "Export completed!"
}

import_data() {
    print_status "Importing Firestore data..."
    gcloud firestore import gs://$IMPORT_PATH \
        --project=$FIREBASE_PROJECT_ID
    print_status "Import completed!"
}

main() {
    check_firebase_cli
    
    case $1 in
        "export") export_data ;;
        "import") import_data ;;
        *) echo "Usage: $0 [export|import]" ;;
    esac
}

main "$@"