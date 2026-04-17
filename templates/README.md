# Plantillas

Las plantillas **componen** varios módulos de `modules/` para un tipo de despliegue concreto.

## Contenido

| Carpeta | Descripción |
|---------|-------------|
| `app-vm` | Red (vNet + subred), NSG asociado a la subred y VM Linux. |
| `app-aks` | Red (vNet + subred dedicada a nodos) y clúster AKS con perfil de red Azure CNI. |

## Variables comunes

Ambas plantillas aceptan un prefijo de nombres (`name_prefix`), etiquetas (`tags`), grupo de recursos y ubicación, además de parámetros específicos (tamaño de VM, versión de Kubernetes, etc.). Los **entornos** en `environments/` delegan en estas plantillas y solo aportan valores por ambiente.

## Uso

Referencia la plantilla desde `environments/<env>/<app>/main.tf` con `source` apuntando a la ruta relativa correcta y pasa las variables definidas en `templates/<nombre>/variables.tf`.
