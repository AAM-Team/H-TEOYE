"use client";

import Link from "next/link";
import { Fragment, type ReactNode } from "react";
import { ExternalLink } from "lucide-react";
import { cn } from "@/lib/utils";

/* ---------- Render de Markdown mínimo (negritas, cursivas, enlaces, listas) ---------- */

export function Enlace({ href, children }: { href: string; children: ReactNode }) {
  const clase = "font-semibold text-teal-ink underline decoration-teal/40 underline-offset-2 hover:decoration-teal";
  if (href.startsWith("/")) {
    return (
      <Link href={href} className={clase}>
        {children}
      </Link>
    );
  }
  return (
    <a href={href} target="_blank" rel="noopener noreferrer" className={cn(clase, "inline-flex items-baseline gap-0.5")}>
      {children}
      <ExternalLink className="size-3 shrink-0 self-center" aria-hidden="true" />
      <span className="sr-only">(se abre en otra pestaña)</span>
    </a>
  );
}

function enLinea(texto: string): ReactNode[] {
  const partes: ReactNode[] = [];
  const patron = /\[([^\]]+)\]\(((?:https?:\/\/|\/)[^\s)]+)\)|\*\*([^*]+)\*\*|(https?:\/\/[^\s)<]+[^\s).,;:<])|(?<![\w])_([^_\n]+)_(?![\w])/g;
  let ultimo = 0;
  let m: RegExpExecArray | null;
  while ((m = patron.exec(texto))) {
    if (m.index > ultimo) partes.push(texto.slice(ultimo, m.index));
    if (m[1]) partes.push(<Enlace key={m.index} href={m[2]}>{m[1]}</Enlace>);
    else if (m[3]) partes.push(<strong key={m.index} className="font-semibold">{m[3]}</strong>);
    else if (m[4]) partes.push(<Enlace key={m.index} href={m[4]}>{m[4].replace(/^https?:\/\//, "").replace(/\/$/, "")}</Enlace>);
    else if (m[5]) partes.push(<em key={m.index} className="text-muted-foreground">{m[5]}</em>);
    ultimo = m.index + m[0].length;
  }
  if (ultimo < texto.length) partes.push(texto.slice(ultimo));
  return partes;
}

export function Markdown({ texto }: { texto: string }) {
  const bloques: ReactNode[] = [];
  let lista: { ordenada: boolean; items: string[] } | null = null;
  const cerrarLista = () => {
    if (!lista) return;
    const Tag = lista.ordenada ? "ol" : "ul";
    bloques.push(
      <Tag key={bloques.length} className={cn("space-y-1 pl-5", lista.ordenada ? "list-decimal" : "list-disc marker:text-orange")}>
        {lista.items.map((it, i) => (
          <li key={i}>{enLinea(it)}</li>
        ))}
      </Tag>,
    );
    lista = null;
  };
  for (const cruda of texto.split("\n")) {
    const linea = cruda.trim();
    const vineta = linea.match(/^[-*•]\s+(.*)$/);
    const numero = linea.match(/^\d+[.)]\s+(.*)$/);
    if (vineta || numero) {
      const ordenada = Boolean(numero);
      if (lista && lista.ordenada !== ordenada) cerrarLista();
      lista ??= { ordenada, items: [] };
      lista.items.push((vineta ?? numero)![1]);
      continue;
    }
    cerrarLista();
    if (!linea) continue;
    if (/^([-*_])\1{2,}$/.test(linea)) {
      bloques.push(<hr key={bloques.length} className="border-border" />);
      continue;
    }
    const titulo = linea.match(/^#{1,4}\s+(.*)$/);
    bloques.push(
      <p key={bloques.length} className={titulo ? "font-semibold text-navy" : undefined}>
        {enLinea(titulo ? titulo[1] : linea)}
      </p>,
    );
  }
  cerrarLista();
  return <div className="space-y-2">{bloques.map((b, i) => <Fragment key={i}>{b}</Fragment>)}</div>;
}

