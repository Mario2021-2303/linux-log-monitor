
#!/bin/bash

# Directorios que vamos a auditar
LOG="/var/log"
HDD="/var/log.hdd"

# Archivo donde guardaremos los resultados
RESULTADO="/home/mario/auditory/log-principal.txt"

# Obtener tamaños totales en bytes
TAM_LOG=$(du -sb "$LOG" 2>/dev/null | cut -f1)
TAM_HDD=$(du -sb "$HDD" 2>/dev/null | cut -f1)

# Obtener fecha de modificación de los directorios
FECHA_LOG=$(stat -c %Y "$LOG" 2>/dev/null)
FECHA_HDD=$(stat -c %Y "$HDD" 2>/dev/null)

# Registrar fecha de auditoría
echo "===== AUDITORIA $(date) =====" >> "$RESULTADO"

# Validar que todos los valores sean numéricos
if [[ "$TAM_LOG" =~ ^[0-9]+$ ]] &&
   [[ "$TAM_HDD" =~ ^[0-9]+$ ]] &&
   [[ "$FECHA_LOG" =~ ^[0-9]+$ ]] &&
   [[ "$FECHA_HDD" =~ ^[0-9]+$ ]]; then

    echo "Datos válidos para auditar." >> "$RESULTADO"

else
    echo "ERROR: Lectura incompleta o sin permisos." >> "$RESULTADO"
    echo "Auditoría interrumpida." >> "$RESULTADO"
    exit 1
fi

# Comparar fechas y tamaños
if [[ "$FECHA_LOG" -eq "$FECHA_HDD" ]] &&
   [[ "$TAM_LOG" -eq "$TAM_HDD" ]]; then

    echo "RESULTADO: Directorios coincidentes en fecha y tamaño." >> "$RESULTADO"

else

    echo "RESULTADO: Se detectaron diferencias." >> "$RESULTADO"
    echo "/var/log: $TAM_LOG bytes | Fecha: $FECHA_LOG" >> "$RESULTADO"
    echo "/var/log.hdd: $TAM_HDD bytes | Fecha: $FECHA_HDD" >> "$RESULTADO"

fi

echo "Auditoria finalizada."
