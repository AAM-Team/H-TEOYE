/**
 * Carga inicial de H-TEOYE.
 *
 * - Dependencias y trámites: catálogo completo del Portal de Trámites mediante el importador
 *   idempotente (el mismo que usa `npm run db:catalogo`).
 * - Datos demostrativos: evaluaciones marcadas con esDemo = true para TODOS los trámites activos, con el mismo
 *   generador determinista que escribe seed.sql para AWS Amplify (prisma/demo/generador.ts). Sólo se agregan a los
 *   trámites que aún no tienen evaluaciones demostrativas; nunca se borran ni se tocan evaluaciones.
 *   Desactívalos con SEED_DEMO=false.
 * - Cuentas del panel (sólo demostración): se crean si no existen, con la contraseña de SEED_PASSWORD
 *   (ver .env.example). Nunca se sobrescribe una cuenta existente.
 */
import "dotenv/config";
import bcrypt from "bcryptjs";
import { PrismaClient, Canal, EstadoAccion, EstadoComentario, Problema, Rol } from "@prisma/client";
import { adaptadorPrisma } from "../src/lib/db/adaptador";
import { importarCatalogo, leerCatalogo } from "./catalogo/importar";
import { accionesDemo, USUARIO_MARCADOR } from "./demo/acciones";
import { evaluacionesDemoDe, fechaDe } from "./demo/generador";
import { USUARIOS_DEMO } from "./demo/usuarios";

const prisma = new PrismaClient({
  adapter: adaptadorPrisma(),
});
async function sembrarPanel() {
  const password = process.env.SEED_PASSWORD;
  if (!password || password.length < 10) {
    console.log("· Cuentas del panel: omitidas (define SEED_PASSWORD con 10+ caracteres; ver .env.example)");
    return;
  }
  const hash = await bcrypt.hash(password, 10);
  const ids: Record<string, string> = {};
  let creadas = 0;
  for (const u of USUARIOS_DEMO) {
    const dep = u.dependencia ? await prisma.dependencia.findUnique({ where: { slug: u.dependencia }, select: { id: true } }) : null;
    const existente = await prisma.usuario.findUnique({ where: { email: u.email }, select: { id: true } });
    if (existente) {
      ids[u.email] = existente.id;
      continue;
    }
    const nuevo = await prisma.usuario.create({
      data: { email: u.email, nombre: u.nombre, rol: Rol[u.rol], passwordHash: hash, dependenciaId: dep?.id ?? null },
      select: { id: true },
    });
    ids[u.email] = nuevo.id;
    creadas++;
  }

  // Acciones de mejora de ejemplo: sólo si aún no hay ninguna.
  let acciones = 0;
  if ((await prisma.accionMejora.count()) === 0) {
    const deps = Object.fromEntries(
      (await prisma.dependencia.findMany({ select: { id: true, slug: true } })).map((d) => [d.slug, d.id]),
    );
    const primerTramite = async (slug: string) =>
      (await prisma.tramite.findFirst({ where: { dependenciaId: deps[slug], activo: true }, orderBy: { orden: "asc" }, select: { id: true } }))?.id ?? null;
    const dias = (n: number) => new Date(Date.now() + n * 86_400_000);
    const coord = ids["coordinacion@hteoye.example"];
    const respAgua = ids["responsable.agua@hteoye.example"];
    const enlaceAgua = ids["enlace.agua@hteoye.example"];
    const respTransito = ids["responsable.transito@hteoye.example"];
    const respTesoreria = ids["responsable.tesoreria@hteoye.example"];
    const datos = [
      {
        dependenciaId: deps["agua-de-hermosillo"], tramiteId: await primerTramite("agua-de-hermosillo"),
        titulo: "Requisitos visibles en ventanilla y en línea",
        descripcion: "Colocar carteles con la lista de requisitos en cada ventanilla y publicar la misma lista en el portal de trámites, para reducir las visitas repetidas.",
        estado: EstadoAccion.EN_PROCESO, creadoPorId: enlaceAgua, validada: true, validadaPorId: respAgua, publicada: true, fechaCompromiso: dias(45),
      },
      {
        dependenciaId: deps["agua-de-hermosillo"], tramiteId: null,
        titulo: "Turnos por mensaje para reducir filas",
        descripcion: "Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.",
        estado: EstadoAccion.PENDIENTE, creadoPorId: enlaceAgua, validada: false, validadaPorId: null, publicada: false, fechaCompromiso: dias(90),
      },
      {
        dependenciaId: deps["seguridad-publica-transito"], tramiteId: await primerTramite("seguridad-publica-transito"),
        titulo: "Pago de infracciones en línea sin intermediarios",
        descripcion: "Habilitar el pago en línea con referencia única y difundir que ningún agente puede cobrar en efectivo.",
        estado: EstadoAccion.EN_REVISION, creadoPorId: respTransito, validada: true, validadaPorId: coord, publicada: true, fechaCompromiso: dias(60),
      },
      {
        dependenciaId: deps["tesoreria-municipal"], tramiteId: await primerTramite("tesoreria-municipal"),
        titulo: "Horario extendido en temporada de predial",
        descripcion: "Abrir las cajas hasta las 18:00 en enero y febrero, cuando se concentran los pagos de predial.",
        estado: EstadoAccion.CONCLUIDA, creadoPorId: coord, validada: true, validadaPorId: respTesoreria, publicada: true, fechaCompromiso: dias(-20),
      },
    ];
    for (const a of datos) {
      if (!a.dependenciaId || !a.creadoPorId) continue;
      await prisma.accionMejora.create({
        data: {
          ...a,
          validadaEn: a.validada ? new Date() : null,
          publicadaEn: a.publicada ? new Date() : null,
          esDemo: true,
        },
      });
      acciones++;
    }
  }
  console.log(`✔ Panel: ${creadas} cuentas nuevas · ${acciones} acciones de ejemplo`);
}

async function main() {
  const sembrarDemo = process.env.SEED_DEMO !== "false";

  const { plan } = leerCatalogo();
  const catalogo = await importarCatalogo(prisma, plan);

  // Datos demostrativos: sólo para los trámites que todavía no tienen (nunca se borran evaluaciones).
  let creados = 0;
  let accionesCreadas = 0;
  if (sembrarDemo) {
    const conDemo = new Set((await prisma.evaluacion.findMany({ where: { esDemo: true }, select: { tramiteId: true }, distinct: ["tramiteId"] })).map((e) => e.tramiteId));
    const tramites = await prisma.tramite.findMany({ where: { activo: true, clave: { not: null } }, include: { dependencia: true } });
    const filas = [];
    for (const t of tramites) {
      if (conDemo.has(t.id) || !t.clave) continue;
      for (const e of evaluacionesDemoDe({ clave: t.clave, dependenciaSlug: t.dependencia.slug, modalidad: t.modalidad?.toLowerCase() })) {
        filas.push({
          tramiteId: t.id,
          dependenciaId: t.dependenciaId,
          folio: e.folio,
          trato: e.trato,
          claridad: e.claridad,
          facilidad: e.facilidad,
          rapidez: e.rapidez,
          satisfaccion: e.satisfaccion,
          canal: e.canal as Canal,
          problemas: e.problemas as Problema[],
          pagoIndebido: e.pagoIndebido,
          comentario: e.comentario,
          estadoComentario: e.estadoComentario as EstadoComentario,
          esDemo: true,
          createdAt: fechaDe(e),
        });
      }
    }
    creados = (await prisma.evaluacion.createMany({ data: filas, skipDuplicates: true })).count;

    // Acciones de mejora de ejemplo para todas las dependencias (autor: cuenta de marcador sin acceso).
    const marcador = await prisma.usuario.upsert({
      where: { email: USUARIO_MARCADOR.email },
      update: {},
      create: { id: USUARIO_MARCADOR.id, email: USUARIO_MARCADOR.email, nombre: USUARIO_MARCADOR.nombre, passwordHash: USUARIO_MARCADOR.passwordHash, rol: Rol.ADMINISTRADOR, activo: false },
      select: { id: true },
    });
    const dependencias = await prisma.dependencia.findMany({ select: { id: true, slug: true } });
    const idDe = new Map(dependencias.map((d) => [d.slug, d.id]));
    const idTramite = new Map(tramites.map((t) => [t.clave, t.id]));
    const acciones = accionesDemo(dependencias, plan.tramites.map((t) => ({ clave: t.clave, dependenciaSlug: t.dependenciaSlug, orden: t.orden })));
    accionesCreadas = (
      await prisma.accionMejora.createMany({
        data: acciones.map((a) => ({
          id: a.id,
          dependenciaId: idDe.get(a.dependenciaSlug)!,
          tramiteId: a.clave ? (idTramite.get(a.clave) ?? null) : null,
          titulo: a.titulo,
          descripcion: a.descripcion,
          estado: a.estado as EstadoAccion,
          fechaCompromiso: a.fechaCompromiso,
          creadoPorId: marcador.id,
          validada: a.validada,
          validadaPorId: a.validada ? marcador.id : null,
          validadaEn: a.validadaEn,
          publicada: a.publicada,
          publicadaEn: a.publicadaEn,
          esDemo: true,
          createdAt: a.createdAt,
        })),
        skipDuplicates: true,
      })
    ).count;
  }

  await sembrarPanel();

  const t = catalogo.totales;
  console.log(
    `✔ Dependencias: ${plan.dependencias.length} · Catálogo: ${t.creado} creados, ${t.asignado} asignados, ` +
      `${t.actualizado} actualizados, ${t["sin cambios"]} sin cambios · ` +
      `Evaluaciones demo: ${creados ? `+${creados}` : "sin cambios"} · Acciones demo: ${accionesCreadas ? `+${accionesCreadas}` : "sin cambios"}`,
  );
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(() => prisma.$disconnect());
