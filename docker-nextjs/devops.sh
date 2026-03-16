#!/bin/bash

# Script simplu pentru gestionat stack-ul Docker DevOps Day 1 (Next.js + nginx)

COMMAND=$1

if [ -z "$COMMAND" ]; then
  echo "Folosire: ./devops.sh {up|down|logs|status|rebuild}"
  exit 1
fi

case "$COMMAND" in
  up)
    echo "Pornez stack-ul cu docker compose..."
    docker compose up -d
    ;;
  down)
    echo "Oprire și curățare containere..."
    docker compose down
    ;;
  logs)
    echo "Logs pentru nextjs-app (Ctrl+C ca să ieși)..."
    docker compose logs -f nextjs-app
    ;;
  status)
    echo "Status containere:"
    docker compose ps
    ;;
  rebuild)
    echo "Rebuild complet (down + up --build)..."
    docker compose down
    docker compose up --build -d
    ;;
  *)
    echo "Comandă necunoscută: $COMMAND"
    echo "Folosire: ./devops.sh {up|down|logs|status|rebuild}"
    exit 1
    ;;
esac
