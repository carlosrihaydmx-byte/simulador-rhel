#!/bin/bash

# Limpiar pantalla y mostrar bienvenida estética
clear
echo -e "\e[1;32m======================================================"
echo -e "   ENTORNO DE SIMULACIÓN CONTROLADO - RHEL / ALMALINUX"
echo -e "         Administración de Sistemas - Grupo 3"
echo -e "======================================================\e[0m"
echo "Escribe 'salir' para terminar la simulación."
echo ""

while true; do
    # Replicar el prompt clásico de root en RHEL
    read -p "[root@servidor-rhel ~]# " COMANDO

    # Quitar espacios extras
    COMANDO=$(echo "$COMANDO" | xargs)

    case "$COMANDO" in
        "salir"|"exit")
            echo "Cerrando entorno de simulación..."
            break
            ;;
        
        # --- TEMA 1: SUSCRIPCIONES (Diapositivas 3 y 4) ---
        "sudo subscription-manager register"|"subscription-manager register")
            echo "Verificando conectividad con la red de Red Hat..."
            sleep 1.5
            echo "Registrando el sistema con credenciales oficiales..."
            sleep 1
            echo -e "\e[1;32mEl sistema ha sido registrado con éxito. ID de sistema: 8da5f8e-4a2b-11ed-b878-0242ac120002\e[0m"
            ;;
            
        "sudo subscription-manager attach --auto"|"subscription-manager attach --auto")
            echo "Buscando suscripciones compatibles..."
            sleep 1
            echo "Vinculando productos automáticamente..."
            sleep 1.5
            echo -e "\e[1;32mSuscripción instalada correctamente: Red Hat Enterprise Linux Server, Standard (Physical Cores)\e[0m"
            ;;
            
        "sudo subscription-manager status"|"subscription-manager status")
            echo "+-------------------------------------------+"
            echo "   Status de Suscripción de Red Hat"
            echo "+-------------------------------------------+"
            echo "Estado general: Con suscripción"
            echo "Tipo de Cuenta: Corporativa"
            echo "Organización: 11029384"
            echo "Fecha de Vencimiento: 2027-06-01"
            echo "Verificación de soporte: ACTIVO"
            ;;

        # --- TEMA 1: GESTIÓN DE REPOSITORIOS Y DNF (Diapositivas 5, 7 y 9) ---
        "sudo dnf repolist all"|"dnf repolist all")
            echo -e "id del repositorio                   nombre del repositorio                   estado"
            echo -e "rhel-9-for-x86_64-appstream-rpms     Red Hat Enterprise Linux 9 AppStream     \e[1;32mhabilitado\e[0m"
            echo -e "rhel-9-for-x86_64-baseos-rpms        Red Hat Enterprise Linux 9 BaseOS        \e[1;32mhabilitado\e[0m"
            echo -e "rhel-9-for-x86_64-highavailability   Red Hat Enterprise Linux 9 High Avail.   \e[1;31mdeshabilitado\e[0m"
            ;;

        "sudo dnf search httpd"|"dnf search httpd")
            echo "Actualizando metadatos de repositorios de Red Hat."
            echo "====================== Resumen de coincidencia de nombres: httpd ======================"
            echo "httpd.x86_64 : Apache HTTP Server"
            echo "httpd-core.x86_64 : Core daemon for the Apache HTTP Server"
            echo "httpd-tools.x86_64 : Tools for use with the Apache HTTP Server"
            ;;

        "sudo dnf search httpd -y"|"sudo dnf install httpd -y"|"dnf install httpd -y"|"sudo yum install httpd")
            echo "Dependencias resueltas de forma automática."
            echo "Instalando: httpd  x86_64  2.4.57-5.el9"
            echo "Instalando dependencias: apr, apr-util, httpd-core, httpd-tools"
            echo "Descargando paquetes..."
            sleep 1
            echo "Ejecutando prueba de transacción... Éxito."
            echo -e "Instalando: httpd-2.4.57-5.el9.x86_64 [####################] 100%"
            echo -e "\e[1;32m¡Listo! El servidor web HTTPD se ha instalado correctamente.\e[0m"
            ;;

        "sudo dnf check-update"|"dnf check-update")
            echo "Cargando metadatos de repositorios..."
            echo "Security: 0 paquetes de actualización de seguridad disponibles."
            echo "El sistema se encuentra actualizado."
            ;;

        "sudo dnf check upgrade -y"|"dnf check upgrade -y"|"sudo dnf upgrade -y")
            echo "Comprobando actualizaciones del sistema completo..."
            sleep 1
            echo "No hay actualizaciones marcadas para instalación."
            echo -e "\e[1;32mSistema optimizado y seguro.\e[0m"
            ;;

        "sudo dnf history"|"dnf history")
            echo "ID     | Línea de comandos        | Fecha y hora     | Acción(es)      | Alterado"
            echo "----------------------------------------------------------------------------------"
            echo "    3  | install httpd -y         | 2026-06-03 23:10 | Install         |    5   "
            echo "    2  | update -y                | 2026-05-15 14:22 | Upgrade         |   42   "
            echo "    1  | system pack install      | 2026-04-01 09:00 | Install         |  298   "
            ;;

        # --- CUALQUIER OTRO COMANDO LOCAL (Temas de Discos, Enlaces, Find) ---
        *)
            if [ ! -z "$COMANDO" ]; then
                # Si el comando no está simulado arriba, se ejecuta de verdad en AlmaLinux
                # Esto permite que lsblk, df -Th, blkid, mkdir, mount, ln, y find FUNCIONEN REALMENTE
                eval "$COMANDO"
            fi
            ;;
    esac
    echo ""
done
