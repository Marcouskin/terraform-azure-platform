# Módulos

Contiene recursos Azure encapsulados y reutilizables. Cada subcarpeta (`vnet`, `nsg`, `vm`, `aks`) expone `variables.tf`, `main.tf` y `outputs.tf` con una responsabilidad clara.

## Contenido

| Carpeta | Función |
|---------|---------|
| `vnet` | Red virtual y subred. |
| `nsg` | Grupo de seguridad de red y asociación a subred. |
| `vm` | Máquina virtual Linux con interfaz de red en una subred. |
| `aks` | Clúster Kubernetes (Azure CNI sobre subred existente). |

## Uso

No se invocan directamente desde la raíz del repo. Las **plantillas** en `templates/` los referencian con `source` y pasan variables coherentes. Para cambiar el comportamiento de un patrón, edita el módulo correspondiente o amplía sus variables sin romper los contratos que consumen las plantillas.
