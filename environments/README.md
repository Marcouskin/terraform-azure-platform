# Entornos

Cada combinación **entorno + aplicación** es un directorio raíz de Terraform independiente (estado propio, backend y `*.tfvars`).

## Estructura

- `dev/` y `prod/` contienen `app-vm` y `app-aks`.
- En cada carpeta: `main.tf` (provider + invocación de plantilla), `variables.tf`, `backend.tf` y `dev.tfvars` o `prod.tfvars`.

## Comandos típicos

```bash
cd environments/dev/app-vm
terraform init
terraform plan -var-file=dev.tfvars
```

Para producción, usa la ruta bajo `prod/` y `-var-file=prod.tfvars`.

## Configuración en tfvars

Opcionalmente define `subscription_id` y `tenant_id`; si los omites, el proveedor `azurerm` usa la suscripción activa de `az login`. Ajusta `name_prefix`, SKUs, reglas NSG, `dns_prefix` (AKS) y claves SSH según tu organización. El backend local puede sustituirse por almacenamiento remoto cuando proceda.
