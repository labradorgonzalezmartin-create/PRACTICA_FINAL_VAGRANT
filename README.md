# 🚀 Proyecto Final: Infraestructura Web de Alta Disponibilidad

Este proyecto implementa un **Cluster Web con Balanceo de Carga** utilizando **Vagrant** y **VirtualBox**. La infraestructura está diseñada para garantizar la alta disponibilidad y la escalabilidad mediante la automatización con scripts de Bash (Infrastructure as Code).

## 🏗️ Arquitectura del Sistema

La infraestructura se compone de **5 máquinas virtuales** basadas en Debian, conectadas en una red privada (`192.168.56.0/24`):

1.  **Load Balancer (Nginx):** `192.168.56.10` - Puerta de entrada que reparte el tráfico.
2.  **Web Server 1 (Apache+PHP):** `192.168.56.11`
3.  **Web Server 2 (Apache+PHP):** `192.168.56.12`
4.  **Web Server 3 (Apache+PHP):** `192.168.56.13`
5.  **Database Server (MariaDB):** `192.168.56.20` - Almacenamiento centralizado.



## 🛠️ Tecnologías Utilizadas

* **Vagrant**: Orquestación de las máquinas virtuales.
* **VirtualBox**: Hipervisor.
* **Nginx**: Configurado como Reverse Proxy y Balanceador de carga.
* **Apache2**: Servidor de aplicaciones web.
* **PHP 8.x**: Lenguaje de programación del lado del servidor.
* **MariaDB/MySQL**: Sistema de gestión de bases de datos.

## 📂 Estructura del Proyecto

```text
.
├── Vagrantfile           # Configuración de las 5 máquinas y red
├── scripts/              # Automatización del aprovisionamiento
│   ├── common.sh         # Configuraciones base de sistema
│   ├── lb.sh             # Instalación y setup de Nginx
│   ├── web.sh            # Instalación de Apache y PHP
│   └── db.sh             # Configuración de MariaDB y seguridad
├── config-files/         # Archivos de configuración pre-configurados
│   └── nginx.conf        # Lógica del balanceador (Round Robin)
└── README.md             # Documentación del proyecto