#!/bin/sh
# Rappel Graphify, silencieux si l'outil n'est pas installé.
command -v graphify >/dev/null 2>&1 || exit 0
exec graphify hook-guard "$1"
