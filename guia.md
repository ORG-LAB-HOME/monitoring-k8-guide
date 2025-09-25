# Guía del Proyecto DevOps
## AKS con Terraform + Stack de Monitoreo

### Descripción del Proyecto

**El problema que resolvemos:**
Cuando tienes aplicaciones corriendo en la nube, no sabes qué está pasando adentro. Es como conducir un auto sin tablero: no ves si se está recalentando, si se está quedando sin gasolina, o si algo está fallando hasta que ya es demasiado tarde.

**Nuestra solución:**
Este proyecto crea un cluster de Kubernetes en Azure con Terraform y le instala un "sistema nervioso completo" de monitoreo. Así puedes ver en tiempo real qué está pasando con tus aplicaciones y resolver problemas antes de que afecten a los usuarios.

---

## Paso a Paso

### PARTE 1: Preparar el Entorno

**Paso 1: Verificar herramientas**
- Tener instalado Azure CLI, Terraform, kubectl y Helm
- Hacer login en Azure

### PARTE 2: Crear la Infraestructura

**Paso 2: Organizar archivos de Terraform**
- `provider.tf` - Configuración de Azure
- `variables.tf` - Variables que podemos cambiar
- `main.tf` - Los recursos principales (cluster, IP pública)
- `outputs.tf` - Información que nos devuelve Terraform
- `terraform.tfvars` - Valores específicos para nuestro proyecto

**Paso 3: Crear el cluster AKS**
```bash
terraform init      # Preparar Terraform
terraform plan       # Ver qué va a crear
terraform apply      # Crear todo en Azure
```

**Paso 4: Conectarse al cluster**
```bash
az aks get-credentials --resource-group rg-aks-devops-eastus --name aks-devops-cluster
kubectl get nodes    # Verificar que funciona
```

### PARTE 3: Instalar Monitoreo

**Paso 5: Crear namespace para monitoreo**
```bash
kubectl create namespace monitoring
```

**Paso 6: Instalar Prometheus (para métricas)**
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install prometheus prometheus-community/prometheus -n monitoring
```

**Paso 7: Instalar Grafana (para visualizar)**
```bash
helm repo add grafana https://grafana.github.io/helm-charts
helm install grafana grafana/grafana -n monitoring
```

**Paso 8: Instalar Loki (para logs)**
```bash
helm install loki grafana/loki -n monitoring
```

**Paso 9: Hacer Grafana accesible desde internet**
```bash
kubectl patch svc grafana -n monitoring -p '{"spec":{"type":"LoadBalancer"}}'
```

### PARTE 4: Configurar Dashboards

**Paso 10: Conectar fuentes de datos en Grafana**
- Abrir Grafana en el navegador
- Agregar Prometheus: `http://prometheus-server.monitoring.svc.cluster.local:80`
- Agregar Loki: `http://loki.monitoring.svc.cluster.local:3100`

**Paso 11: Importar dashboard**
- Subir el archivo `aks-dashboard.json` para ver métricas bonitas

---

## ¿Qué hace cada herramienta y cómo trabajan juntas?

### El Problema sin Monitoreo
Imagina que eres doctor pero no puedes:
- Tomar la presión del paciente (métricas)
- Escuchar sus síntomas (logs)
- Ver los resultados en un formato entendible (visualización)

### La Solución: El Trío de Monitoreo

### Prometheus - "El Medidor"
**¿Qué hace?** Es como un enfermero que toma constantemente los signos vitales del sistema.
- Mide CPU, memoria, disco, red cada pocos segundos
- Guarda estos números en una base de datos especial
- Es el "recolector de datos" del equipo

### Loki - "El Grabador"
**¿Qué hace?** Es como una grabadora que registra todo lo que "dicen" las aplicaciones.
- Recopila todos los mensajes de error, advertencias, información
- Los organiza por fecha y aplicación
- Es el "historiador" que guarda la evidencia de qué pasó

### Grafana - "El Traductor"
**¿Qué hace?** Es como un doctor que interpreta todos los estudios y te explica qué significan.
- Toma los números de Prometheus y los convierte en gráficos
- Toma los logs de Loki y los muestra organizados
- Es el "intérprete" que hace todo entendible

### Cómo Trabajan Juntos - El Flujo Completo

**Escenario práctico:**
1. Tu aplicación empieza a ir lenta
2. **Prometheus** detecta que el CPU está al 90%
3. **Loki** captura logs que muestran errores de base de datos
4. **Grafana** te muestra en un dashboard que el problema empezó a las 2:30 PM cuando se disparó el uso de CPU, y en la misma pantalla puedes ver los logs de error
5. Resultado: En 2 minutos sabes exactamente qué pasó y cuándo

**Sin este sistema:** Tardarías horas revisando servidor por servidor, buscando logs en diferentes lugares, sin correlacionar cuándo empezó el problema.

---

## ¿Por qué es útil todo esto?

**Para desarrolladores:**
- Ves si tu app está consumiendo mucha memoria
- Encuentras errores más rápido
- Sabes cuándo algo está fallando

**Para operaciones:**
- Monitoreas si el servidor necesita más recursos
- Te enteras de problemas antes de que los usuarios se quejen
- Tienes datos para decidir si necesitas más servidores

**Para el negocio:**
- Reduces el tiempo que está caído el sistema
- Optimizas costos al usar recursos eficientemente
- Tomas decisiones basadas en datos reales

---