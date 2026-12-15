import {
  Briefcase,
  Building2,
  Droplets,
  Eye,
  FileSearch,
  HardHat,
  Headset,
  HeartHandshake,
  House,
  Landmark,
  Lightbulb,
  Map as Mapa,
  Palette,
  Scale,
  ScrollText,
  TrafficCone,
  Trophy,
  Users,
  Venus,
  Zap,
  type LucideIcon,
} from "lucide-react";

const ICONOS: Record<string, LucideIcon> = {
  "tesoreria-municipal": Landmark,
  "agua-de-hermosillo": Droplets,
  "ordenamiento-y-desarrollo-urbano": Building2,
  "seguridad-publica-transito": TrafficCone,
  "dif-hermosillo": HeartHandshake,
  "energia-y-cambio-climatico": Zap,
  "promotora-inmobiliaria": House,
  "instituto-del-deporte": Trophy,
  "inspeccion-y-vigilancia": Eye,
  "servicios-publicos-municipales": Lightbulb,
  "planeacion-urbana-y-movilidad": Mapa,
  "sindicatura-municipal": Scale,
  "secretaria-del-ayuntamiento": ScrollText,
  "atencion-a-la-mujer": Venus,
  "contraloria-municipal": FileSearch,
  transparencia: FileSearch,
  "participacion-ciudadana": Users,
  "oficialia-mayor": Briefcase,
  "cultura-y-arte": Palette,
  "atencion-ciudadana": Headset,
  "concertacion-obra-publica": HardHat,
};

/** Ícono representativo de cada dependencia (decorativo). */
export function IconoDependencia({ slug, className }: { slug: string; className?: string }) {
  const Icono = ICONOS[slug] ?? Building2;
  return <Icono className={className} aria-hidden="true" />;
}
