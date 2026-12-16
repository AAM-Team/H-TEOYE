#!/usr/bin/env bash
# Publica dist/ en una función Lambda con URL pública (actividad «Crear una aplicación web con AWS Lambda»).
# Crea o actualiza: el rol presentacion-hteoye-lambda (sólo registros en CloudWatch), el grupo de registros con
# 14 días de retención, la función presentacion-hteoye y su URL pública. Uso: bash presentacion/despliegue/desplegar-lambda.sh
set -euo pipefail
NOMBRE=presentacion-hteoye
REGION=us-east-2
ROL=presentacion-hteoye-lambda
aqui=$(cd "$(dirname "$0")" && pwd)
dist="$aqui/../dist"
export AWS_REGION=$REGION AWS_PAGER=""
cuenta=$(aws sts get-caller-identity --query Account --output text)

# Paquete: el servidor y el sitio (sin el ZIP ni el PDF, que pasan del límite de 6 MB por respuesta)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/sitio"
cp "$aqui/lambda/index.mjs" "$tmp/"
cp -r "$dist/index.html" "$dist/media" "$dist/csp.json" "$tmp/sitio/"
cp "$dist/H-TEOYE-presentacion-ligera.html" "$tmp/sitio/ligera.html"
(cd "$tmp" && zip -qr -9 paquete.zip index.mjs sitio)
echo "Paquete: $(du -h "$tmp/paquete.zip" | cut -f1)"

# Rol de ejecución: sólo puede escribir sus registros
if ! aws iam get-role --role-name $ROL >/dev/null 2>&1; then
  aws iam create-role --role-name $ROL --description "Ejecución de la función $NOMBRE" \
    --assume-role-policy-document "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"lambda.amazonaws.com\"},\"Action\":\"sts:AssumeRole\",\"Condition\":{\"StringEquals\":{\"aws:SourceAccount\":\"$cuenta\"}}}]}" >/dev/null
  aws iam put-role-policy --role-name $ROL --policy-name registros \
    --policy-document "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Action\":[\"logs:CreateLogStream\",\"logs:PutLogEvents\"],\"Resource\":\"arn:aws:logs:$REGION:$cuenta:log-group:/aws/lambda/$NOMBRE:*\"}]}"
  echo "Rol creado; esperando a que IAM lo propague…"; sleep 12
fi
aws logs create-log-group --log-group-name /aws/lambda/$NOMBRE 2>/dev/null || true
aws logs put-retention-policy --log-group-name /aws/lambda/$NOMBRE --retention-in-days 14

# Función
if aws lambda get-function --function-name $NOMBRE >/dev/null 2>&1; then
  aws lambda update-function-code --function-name $NOMBRE --zip-file "fileb://$tmp/paquete.zip" >/dev/null
else
  aws lambda create-function --function-name $NOMBRE --runtime nodejs22.x --architectures arm64 \
    --handler index.handler --memory-size 512 --timeout 10 --zip-file "fileb://$tmp/paquete.zip" \
    --role "arn:aws:iam::$cuenta:role/$ROL" --description "Presentación de H-TEOYE (AWS User Group Hermosillo)" >/dev/null
fi
aws lambda wait function-updated-v2 --function-name $NOMBRE

# URL pública: sin autenticación, sólo para invocar esta función a través de su URL
if ! aws lambda get-function-url-config --function-name $NOMBRE >/dev/null 2>&1; then
  aws lambda create-function-url-config --function-name $NOMBRE --auth-type NONE >/dev/null
  aws lambda add-permission --function-name $NOMBRE --statement-id url-publica --action lambda:InvokeFunctionUrl \
    --principal "*" --function-url-auth-type NONE >/dev/null
  aws lambda add-permission --function-name $NOMBRE --statement-id url-publica-invocar --action lambda:InvokeFunction \
    --principal "*" --invoked-via-function-url >/dev/null
fi
echo "URL: $(aws lambda get-function-url-config --function-name $NOMBRE --query FunctionUrl --output text)"
