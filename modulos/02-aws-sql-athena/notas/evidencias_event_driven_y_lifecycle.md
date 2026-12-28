# Evidencias event-driven y políticas de ciclo de vida (Módulo 2)

## Flujo observado
- **Landing:** prefijo con partición por año (`Year=2026/`) y archivo `cities.csv`.
- **Notificaciones:** evento de creación de objetos conectado a topic SNS para orquestación/consumo posterior.
- **Ciclo de vida (S3 Lifecycle):**
  - Transiciones escalonadas a clases de menor coste (por ejemplo, IA y archivo/recuperación instantánea) para versiones actuales.
  - Expiración/retención acotada en resultados temporales de Athena para evitar acumulación residual.

## Higiene de repositorio
- Las capturas publicadas deben recortarse para ocultar IDs de cuenta, ARNs completos y correos personales.
