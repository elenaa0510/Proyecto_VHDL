# Trabajo de VHDL: Generador de colores RGB

[![FPGA](https://img.shields.io/badge/FPGA-Artix--7%20(Nexys4%20DDR%20%2F%20A7)-blue)](https://digilent.com/reference/programmable-logic/nexys-a7/start)
[![Lenguaje](https://img.shields.io/badge/Lenguaje-VHDL-00599C)](https://es.wikipedia.org/wiki/VHDL)
[![Entorno](https://img.shields.io/badge/IDE-Xilinx%20Vivado-03234B)](https://www.amd.com/en/products/software/adaptive-socs-and-fpgas/vivado.html)
[![Control de versiones](https://img.shields.io/badge/Git-GitHub-F05032?logo=git)](https://github.com/)

Desarrollo de un proyecto de sistemas electrónicos basado en un **generador de colores RGB mediante PWM**, implementado mediante en **VHDL** sobre la placa de desarrollo **Digilent Nexys4 DDR / A7**.

---

## 📖 Descripción

Este repositorio contiene el código fuente sintetizable, los bancos de pruebas (*testbenches*) y los archivos de configuración necesarios para el desarrollo de un sistema digital síncrono de generación de color utilizando una FPGA Artix-7.

El sistema permite al usuario controlar de forma independiente la intensidad luminosa (ciclo de trabajo PWM) de los canales **Rojo (R)**, **Verde (G)** y **Azul (B)** de un LED RGB, logrando generar al menos $16^3 = 4096$ colores distintos.

Además, incorpora visualización en tiempo real en los displays de 7 segmentos.

### ⚙️ Funcionalidades y componentes

- **Pulsadores de control:** selección del canal activo (`R`, `G` o `B`) e incremento/decremento del nivel de brillo en 16 niveles (4 bits por canal).
- **Acondicionamiento de entradas:** sincronización de señales externas y filtrado antirrebote (*debouncer*) en todos los pulsadores.
- **LED RGB principal (`LED16`):** generación del color resultante mediante tres moduladores PWM independientes.
- **Displays de 7 segmentos:** indicación en tiempo real del canal seleccionado (`r`, `G`, `b`) y del nivel hexadecimal (`0`–`F`) de cada canal.
En caso de desarrollar el código para el color complementario se usará
- **LED RGB secundario (`LED17`):** visualización opcional del color complementario mediante interruptor de modo.

---

## 🛠️ Tecnologías y herramientas

- **Placa de desarrollo:** Digilent Nexys4 DDR / Nexys A7-100T (FPGA Artix-7, reloj de 100 MHz).
- **Lenguaje de descripción hardware:** VHDL.
- **Entorno de desarrollo y simulación:** Xilinx Vivado.
- **Control de versiones:** Git y GitHub.
---

## 📚 Wiki

La documentación detallada del proyecto se encuentra en la Wiki de este repositorio.

En ella se recoge la información relativa a la arquitectura del sistema, el diagrama de bloques, la máquina de estados, la descripción de cada módulo VHDl, el pinout y los resultados de las simulaciones.

➡️ **Acceso a la Wiki:** [Consultar la Wiki del proyecto](https://github.com/elenaa0510/Proyecto_VHDL/wiki)

---

## 📁 Estructura del repositorio

El proyecto se organiza siguiendo una estructura modular limpia (con archivos temporales filtrados mediante `.gitignore`):

- `src/`: código fuente VHDL sintetizable (`TOP.vhd`, `input_cond.vhd`, `fsm_control.vhd`, `color_counter.vhd`, `pwm_gen.vhd`, `display_7seg.vhd`).
- `sim/`: bancos de pruebas (`*_tb.vhd`) y configuración de visualización de ondas (`*.wcfg`).
- `constraints/`: fichero de restricciones físicas y asignación de pines de la placa (`*.xdc`).
- `docs/`: memoria técnica del proyecto en PDF y diagramas de bloques y estados.
- `*.xpr`: archivo principal del proyecto en Xilinx Vivado.
- `README.md`: descripción general y documentación del repositorio.
---

## 👥 Integrantes

Proyecto desarrollado en grupo por:

- **Integrante 1:** Elena Madera.
- **Integrante 2:** Silvia Mera.
- **Integrante 3:** Sofía Ochoa.

---

## 🤝 Trabajo colaborativo

El desarrollo del proyecto se realiza de forma colaborativa mediante Git y GitHub.

Se utiliza el control de versiones para gestionar las modificaciones del código, mantener un historial de cambios y facilitar la coordinación entre los integrantes del grupo.

---

## 🎓 Asignatura

**Sistemas Electrónicos Digitales**

Curso académico: **2026-2027**
