/**
 * Lee el cuerpo de una petición en memoria con un tamaño máximo. Corta en cuanto se pasa (no espera a recibir
 * todo) y nunca escribe en disco. Lanza Error("grande") si se excede.
 */
export async function leerCuerpoLimitado(req: Request, maxBytes: number): Promise<Uint8Array> {
  const declarado = Number(req.headers.get("content-length") ?? 0);
  if (declarado > maxBytes) throw new Error("grande");
  if (!req.body) return new Uint8Array();
  const lector = req.body.getReader();
  const trozos: Uint8Array[] = [];
  let total = 0;
  while (true) {
    const { value, done } = await lector.read();
    if (done) break;
    total += value.byteLength;
    if (total > maxBytes) {
      lector.cancel().catch(() => {});
      throw new Error("grande");
    }
    trozos.push(value);
  }
  const bytes = new Uint8Array(total);
  let pos = 0;
  for (const t of trozos) {
    bytes.set(t, pos);
    pos += t.byteLength;
  }
  return bytes;
}
