"use client";

import { createContext, useContext, type ReactNode } from "react";
import { useConversacion, type Conversacion } from "./use-conversacion";

/**
 * Una sola conversación para todo el portal: el botón flotante (burbuja, panel y pantalla completa) y la página
 * /asistente leen y escriben el mismo estado, así nunca se pierde el historial al cambiar de vista.
 */
const Contexto = createContext<Conversacion | null>(null);

export function ProveedorConversacion({ children }: { children: ReactNode }) {
  const conversacion = useConversacion();
  return <Contexto.Provider value={conversacion}>{children}</Contexto.Provider>;
}

export function useConversacionCompartida() {
  const c = useContext(Contexto);
  if (!c) throw new Error("useConversacionCompartida debe usarse dentro de <ProveedorConversacion>");
  return c;
}
