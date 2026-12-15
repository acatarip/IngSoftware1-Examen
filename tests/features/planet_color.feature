# language: es
Característica: Control de lotes, ventas POS y roles RBAC en Planet Color

  Escenario: HU-001 - Detección de lote próximo a vencer (<= 30 días)
    Dado que existe el producto "Leche Evaporada Gloria 400g"
    Cuando el "repositor" registra un ingreso de 24 unidades con vencimiento en 20 días
    Entonces el sistema marca el lote como "PROXIMO_A_VENCER"

  Escenario: HU-002 - Venta en POS con cálculo de IGV 18%
    Dado que el producto "Cuaderno A4 Rayado" tiene stock 10 y precio S/ 10.00
    Cuando el "vendedor" registra una venta de 2 unidades
    Entonces el total es S/ 20.00 con IGV 18% incluido y el stock pasa a 8

  Escenario: HU-003 - Bloqueo de acceso financiero a rol Vendedor
    Dado que el usuario inició sesión con rol "vendedor"
    Cuando intenta acceder a "/api/finance/summary"
    Entonces el sistema responde HTTP 403 Forbidden
