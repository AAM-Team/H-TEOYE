import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { Laboratorio } from "@/components/laboratorio/laboratorio";
import { iaDisponible } from "@/lib/asistente/configuracion";
import { FECHA_EXTRACCION, TOTAL_TRAMITES } from "@/lib/asistente/catalogo";
import { laboratorioActivo } from "@/lib/asistente/laboratorio";
import { FALLAS } from "@/lib/asistente/llm/mock";

export const dynamic = "force-dynamic";
export const metadata: Metadata = { title: "Laboratorio de Sol", robots: { index: false, follow: false } };

/** Herramienta local para ver cómo decide Sol. En producción (o sin ASISTENTE_LAB=1) responde 404. */
export default function LaboratorioPage() {
  if (!laboratorioActivo()) notFound();
  return <Laboratorio iaDisponible={iaDisponible()} fallas={FALLAS} catalogo={{ total: TOTAL_TRAMITES, fecha: FECHA_EXTRACCION }} />;
}
