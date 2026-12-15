/** Cuentas de demostración del panel institucional (dominio .example: no son correos reales). */
export const USUARIOS_DEMO = [
  { email: "coordinacion@hteoye.example", nombre: "Mariana Coordinación", rol: "ADMINISTRADOR", dependencia: null },
  { email: "responsable.agua@hteoye.example", nombre: "Jorge Responsable Agua", rol: "RESPONSABLE", dependencia: "agua-de-hermosillo" },
  { email: "enlace.agua@hteoye.example", nombre: "Lucía Enlace Agua", rol: "ENLACE", dependencia: "agua-de-hermosillo" },
  { email: "responsable.transito@hteoye.example", nombre: "Ramón Responsable Tránsito", rol: "RESPONSABLE", dependencia: "seguridad-publica-transito" },
  { email: "responsable.tesoreria@hteoye.example", nombre: "Elena Responsable Tesorería", rol: "RESPONSABLE", dependencia: "tesoreria-municipal" },
] as const;
