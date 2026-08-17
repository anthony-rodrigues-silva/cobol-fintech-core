#!/bin/bash
# Compila os módulos e gera o executável unificado
cobc -c AUDITLOG.CBL
cobc -c TRANSACT.CBL
cobc -x MAIN.CBL AUDITLOG.o TRANSACT.o -o fintech_core

echo "Compilação concluída! Execute com: ./fintech_core"