

# Prototipo de Sistema de Gestión para Inversiones Multimarca TRC

## Descripción del Prototipo
Este proyecto consiste en el diseño y desarrollo de un prototipo de sistema de gestión de inventario para la empresa Inversiones Multimarca TRC. El objetivo principal es ofrecer una solución visual y funcional que permita a la empresa controlar sus productos, movimientos de inventario, usuarios, clientes, proveedores y reportes, todo desde una interfaz moderna, intuitiva y adaptada a sus necesidades.

El prototipo está elaborado utilizando HTML y CSS, siguiendo una estructura modular y reutilizando estilos para mantener coherencia visual en todas las vistas. Se han creado pantallas para:
- Dashboard (panel principal)
- Gestión de productos (listado, registro, edición)
- Entradas y salidas de inventario
- Movimientos de productos
- Gestión de usuarios (formulario y listado)
- Gestión de clientes y proveedores
- Generación y visualización de reportes

Cada módulo cuenta con tablas compactas, paneles de filtros, botones de acción y elementos visuales que facilitan la navegación y la experiencia del usuario. El diseño es responsivo y pensado para su futura integración con backend y base de datos.

## Lógica de Negocio y Plan de Implementación
La lógica de negocio del sistema se basa en las siguientes reglas y procesos:

- Control de stock: El sistema debe permitir registrar entradas y salidas de productos, actualizar automáticamente el stock y alertar sobre niveles bajos o agotados.
- Gestión de usuarios: Solo usuarios autorizados pueden realizar operaciones críticas. Se implementa un sistema de roles y permisos.
- Registro de movimientos: Cada entrada o salida genera un movimiento que queda registrado para auditoría y reportes.
- Reportes: El sistema permite generar reportes filtrados por fechas, usuarios, tipo de movimiento, productos, etc., y exportarlos en formatos imprimibles (por ejemplo, PDF).
- Soft delete: En vez de eliminar registros, se marcan como inactivos para mantener la integridad y trazabilidad de los datos.
- Seguridad y trazabilidad: Todas las acciones relevantes quedan registradas para auditoría.

### Plan de Ejecución
1. **Frontend:** Se desarrolla primero el prototipo visual en HTML y CSS, asegurando la experiencia de usuario y la coherencia visual.
2. **Backend:** Se planea implementar la lógica de negocio en PHP, conectando con una base de datos relacional (MySQL) y aplicando el patrón MVC para separar responsabilidades.
3. **Base de datos:** Se diseña una base de datos relacional con tablas para productos, usuarios, clientes, proveedores, movimientos, entradas, salidas y reportes, asegurando relaciones y restricciones de integridad.
4. **Integración:** El frontend se conectará al backend mediante peticiones HTTP (AJAX o fetch), permitiendo la gestión dinámica de los datos.
5. **Seguridad:** Se implementarán controles de acceso, validaciones y registro de auditoría para proteger la información y garantizar el correcto funcionamiento del sistema.

---

Este prototipo es la base para el desarrollo completo del sistema, permitiendo a Inversiones Multimarca TRC visualizar y validar la solución antes de su implementación final.