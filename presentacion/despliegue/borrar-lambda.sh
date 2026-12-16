#!/usr/bin/env bash
# Borra todo lo que crea desplegar-lambda.sh: la URL, la función, sus registros y su rol.
# Uso: bash presentacion/despliegue/borrar-lambda.sh
set -euo pipefail
NOMBRE=presentacion-hteoye
ROL=presentacion-hteoye-lambda
export AWS_REGION=us-east-2 AWS_PAGER=""
read -r -p "Esto borra la función $NOMBRE y su URL pública. ¿Continuar? (escribe sí) " r
[ "$r" = "sí" ] || { echo "Cancelado."; exit 1; }
aws lambda delete-function-url-config --function-name $NOMBRE 2>/dev/null || true
aws lambda delete-function --function-name $NOMBRE 2>/dev/null || true
aws logs delete-log-group --log-group-name /aws/lambda/$NOMBRE 2>/dev/null || true
aws iam delete-role-policy --role-name $ROL --policy-name registros 2>/dev/null || true
aws iam delete-role --role-name $ROL 2>/dev/null || true
echo "Listo: no queda nada de $NOMBRE."
