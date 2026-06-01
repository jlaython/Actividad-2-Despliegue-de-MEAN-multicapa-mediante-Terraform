# Stack_MEAN Terraform Template (AWS)

Plantilla Terraform para desplegar una stack MEAN en **dos EC2**:

- Nodo 1: Nginx + Node.js + app (frontend/backend de ejemplo)
- Nodo 2: MongoDB (en subred privada)
- ALB (Application Load Balancer) delante del nodo app
- NAT Gateway para salida a Internet del nodo MongoDB privado

## Estructura

- `main.tf`: orquestación de módulos
- `variables.tf`: entradas del proyecto
- `outputs.tf`: salidas solicitadas en la evaluación
- `modules/network`: VPC, subredes, IGW, NAT, routing
- `modules/security`: security groups
- `modules/compute`: EC2 app + EC2 MongoDB y user_data
- `modules/alb`: ALB + target group + listener
- `templates/`: scripts de bootstrap para app y mongodb

## Criterio 1: Modularización y Security Groups

Se han definido **4 módulos** para separar responsabilidades y facilitar mantenimiento:

1. `network`
- Crea VPC, 2 subredes públicas, 2 privadas, IGW y NAT Gateway.
- Public subnet para ALB y nodo app.
- Private subnet para MongoDB.

2. `security`
- `alb_sg`: permite HTTP 80 desde Internet.
- `app_sg`: permite HTTP 80 solo desde `alb_sg`, y SSH desde `allowed_ssh_cidr`.
- `mongo_sg`: permite MongoDB 27017 solo desde `app_sg`, y SSH desde `allowed_ssh_cidr`.

3. `compute`
- Lanza EC2 app (Nginx + Node.js + app) con IP pública.
- Lanza EC2 MongoDB en subred privada sin IP pública.

4. `alb`
- Crea ALB público, target group y listener HTTP.
- Registra el nodo app como target.

## Criterio 2: Balanceador de carga

Incluye ALB con:

- Listener HTTP en puerto 80.
- Target group HTTP puerto 80.
- Health check en `/`.
- Forward de tráfico al nodo app.

## Criterio 3: Outputs Terraform

`outputs.tf` incluye:

- IP pública de nodo app: `app_public_ip`
- IP privada de nodo app: `app_private_ip`
- IP pública de nodo mongodb: `mongodb_public_ip` (vacía/null al ser privada)
- IP privada de nodo mongodb: `mongodb_private_ip`
- DNS del balanceador: `alb_dns_name`
- IP pública del NAT Gateway: `nat_gateway_public_ip`

## Uso

1. Copia el ejemplo de variables:

```bash
cp terraform.tfvars.example terraform.tfvars
```

2. Edita `terraform.tfvars` con tu `key_name` y `allowed_ssh_cidr`.

3. Ejecuta:

```bash
terraform init
terraform plan
terraform apply
```

4. Prueba la app con el DNS del ALB (`alb_dns_name`).

## Notas

- El nodo MongoDB queda en privado y usa el NAT Gateway para salida.
- El ejemplo instala MongoDB mediante contenedor Docker para simplificar bootstrap.
- Para entorno productivo: habilitar TLS en ALB, restringir más SSH, activar autenticación de MongoDB y gestión de secretos.
