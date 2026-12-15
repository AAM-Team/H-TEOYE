import { NextResponse } from "next/server";
import { politicaPermisos } from "@/lib/asistente/capacidades";

/**
 * Permissions-Policy calculada en cada petición: el micrófono sólo se habilita para este sitio cuando
 * ASISTENTE_VOZ=1, sin volver a compilar. El resto de las cabeceras de seguridad sigue en next.config.ts.
 */
export function proxy() {
  const respuesta = NextResponse.next();
  respuesta.headers.set("Permissions-Policy", politicaPermisos());
  return respuesta;
}

export const config = {
  // Sólo documentos y API: los archivos estáticos no necesitan la política.
  matcher: ["/((?!_next/static|_next/image|marca/|icon|apple-icon|favicon).*)"],
};
