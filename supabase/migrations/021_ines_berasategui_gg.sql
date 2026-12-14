-- ═══════════════════════════════════════════════════════════════════════
-- Migration 021 — Ines Berasategui, nueva Gerenta General de ArgenDreams
--
-- Pedido de Diego K a Fer (14-dic-26): "tiene que tener acceso a todo".
-- Igual que los directores (017): rol admin + superadmin hardcodeado en
-- index.html (SUPERADMINS_USUARIOS) -> ve todo + Configuracion de usuarios.
-- notif_admin_bulk = false como los directores (no recibe un WhatsApp por
-- cada tasacion nueva); se prende desde Configuracion si lo pide.
--
-- YA CORRIDA el 14-dic-26 via Management API. La clave real NO va en este
-- archivo (repo publico): reemplazar <CLAVE_GENERICA> si hay que rehacerla.
-- ═══════════════════════════════════════════════════════════════════════

INSERT INTO usuarios (
  usuario, clave, nombre, rol, activo, debe_cambiar_clave,
  telefono_wa, notificaciones_wa, notif_admin_bulk
) VALUES (
  'inesb', '<CLAVE_GENERICA>', 'Ines Berasategui', 'admin', true, true,
  '5491180245319', true, false
)
ON CONFLICT (usuario) DO NOTHING;
