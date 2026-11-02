-- ═══════════════════════════════════════════════════════════════════════
-- Migration 020 — usuario "tabletobelisco" (tablet compartida del local Obelisco)
--
-- Pedido de Diego K a Fer (2-nov-26): usuario rol vendedor para la tablet
-- del local Obelisco. Queda bajo `martinp` igual que el resto del local.
--
-- Es un equipo compartido, no una persona: sin telefono, sin avisos de
-- WhatsApp (notificaciones_wa = false) y SIN cambio de clave forzado
-- (si no, el primero que entra la cambia y el resto queda afuera).
--
-- YA CORRIDA el 2-nov-26 via Management API. La clave real NO va en este
-- archivo (repo publico): reemplazar <CLAVE_TABLET> si hay que rehacerla.
-- ═══════════════════════════════════════════════════════════════════════

INSERT INTO usuarios (
  usuario, clave, nombre, rol, activo, debe_cambiar_clave,
  telefono_wa, notificaciones_wa, notif_admin_bulk, supervisor_id
) VALUES (
  'tabletobelisco', '<CLAVE_TABLET>', 'Tablet Obelisco', 'vendedor', true, false,
  null, false, true,
  (SELECT id FROM usuarios WHERE usuario = 'martinp')
)
ON CONFLICT (usuario) DO NOTHING;
