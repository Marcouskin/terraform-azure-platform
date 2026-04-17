# Plataforma Terraform para Azure

Repositorio de infraestructura como código organizado en **módulos** reutilizables, **plantillas** (composición de módulos) y **entornos** (configuración y despliegue por ambiente y aplicación).

## Flujo general

1. **modules/** — Bloques de bajo nivel (vNet, NSG, VM, AKS) con interfaces estables (`variables` / `outputs`).
2. **templates/** — Orquestan módulos para un patrón de aplicación (`app-vm`, `app-aks`).
3. **environments/** — Fijan provider, backend, valores por entorno (`dev` / `prod`) y llaman a una plantilla con rutas relativas.

## Uso rápido

Desde un directorio de entorno concreto (ejemplo: VM en desarrollo):

```bash
cd environments/dev/app-vm
terraform init
terraform plan -var-file=dev.tfvars
```

Se sustituye la ruta y el archivo `-var-file` según el entorno (`prod.tfvars` en `prod/`).

## Requisitos

- Terraform `>= 1.5`
- Cuenta y suscripción de Azure; autenticación mediante `az login` (u otro método soportado por el provider `azurerm`). Si no defines `subscription_id` ni `tenant_id` en el `.tfvars`, se usa la suscripción predeterminada de la CLI.
- En `*.tfvars`, sustituye la clave SSH de ejemplo por una clave real antes de `apply` en escenarios VM.

## Nota sobre el estado

Cada carpeta de entorno incluye un backend **local** en `backend.tf` para poder ejecutar `terraform init` sin configuración adicional. Para equipos, se sustituye por un backend remoto (por ejemplo Azure Storage) y se usa `-backend-config` según convención.
