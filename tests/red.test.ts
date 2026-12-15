import { describe, expect, it } from "vitest";
import { SIN_IP, interpretarConfiguracion, ipCliente } from "@/lib/red/ip-cliente";
import { mismoOrigen } from "@/lib/red/origen";

const h = (valores: Record<string, string>) => new Headers(valores);

describe("ipCliente", () => {
  it("en producción usa x-real-ip por defecto", () => {
    expect(ipCliente(h({ "x-real-ip": "203.0.113.7", "x-forwarded-for": "1.1.1.1" }), { produccion: true })).toBe("203.0.113.7");
  });

  it("nunca toma el primer valor de X-Forwarded-For, que el cliente puede inventar", () => {
    const cabeceras = h({ "x-forwarded-for": "6.6.6.6, 198.51.100.4" });
    expect(ipCliente(cabeceras, { configuracion: "x-forwarded-for:1", produccion: true })).toBe("198.51.100.4");
    expect(ipCliente(cabeceras, { configuracion: "x-forwarded-for:2", produccion: true })).toBe("6.6.6.6");
  });

  it("con más saltos de los que hay, comparte el cupo en lugar de confiar en el cliente", () => {
    expect(ipCliente(h({ "x-forwarded-for": "198.51.100.4" }), { configuracion: "x-forwarded-for:2", produccion: true })).toBe(SIN_IP);
  });

  it("acepta una cabecera propia del proxy y quita el puerto", () => {
    expect(ipCliente(h({ "cloudfront-viewer-address": "203.0.113.9:44321" }), { configuracion: "cloudfront-viewer-address", produccion: true })).toBe("203.0.113.9");
    expect(ipCliente(h({ "x-real-ip": "[2001:db8::1]:443" }), { produccion: true })).toBe("2001:db8::1");
    // AWS Amplify: no envía x-real-ip; CloudFront escribe cloudfront-viewer-address (IPv4 «IP:puerto» o IPv6 sin corchetes).
    const amplify = { configuracion: "cloudfront-viewer-address", produccion: true };
    expect(ipCliente(h({ "cloudfront-viewer-address": "2001:db8:abcd::7:51234" }), amplify)).toBe("2001:db8:abcd::7");
    expect(ipCliente(h({ "cloudfront-viewer-address": "2001:db8:abcd::7:40000" }), amplify)).toBe("2001:db8:abcd::7"); // otro puerto, mismo cupo
    expect(ipCliente(h({ "x-forwarded-for": "6.6.6.6, 203.0.113.9" }), amplify)).toBe(SIN_IP);
  });

  it("rechaza valores que no son una IP", () => {
    expect(ipCliente(h({ "x-real-ip": "<script>" }), { produccion: true })).toBe(SIN_IP);
  });

  it("«ninguna» hace que todas las peticiones compartan un cupo", () => {
    expect(ipCliente(h({ "x-real-ip": "203.0.113.7" }), { configuracion: "ninguna", produccion: true })).toBe(SIN_IP);
  });

  it("en desarrollo usa el último X-Forwarded-For o «conexion-local»", () => {
    expect(ipCliente(h({ "x-forwarded-for": "10.0.0.2" }), { produccion: false })).toBe("10.0.0.2");
    expect(ipCliente(h({}), { produccion: false })).toBe("conexion-local");
  });

  it("interpreta configuraciones inválidas como «ninguna»", () => {
    expect(interpretarConfiguracion("x real ip!", true)).toEqual({ tipo: "ninguna" });
  });
});

describe("mismoOrigen", () => {
  const peticion = (cabeceras: Record<string, string>) => new Request("https://h-teoye.example/api/asistente", { method: "POST", headers: cabeceras });
  const entorno = { produccion: true };

  it("acepta el propio sitio", () => {
    expect(mismoOrigen(peticion({ origin: "https://h-teoye.example", "sec-fetch-site": "same-origin" }), entorno)).toBe(true);
  });

  it("acepta el host de una vista previa detrás de un proxy", () => {
    const r = peticion({ origin: "https://rama.example.app", host: "rama.example.app", "sec-fetch-site": "same-origin" });
    expect(mismoOrigen(r, entorno)).toBe(true);
  });

  it("acepta SITIO_URL y los orígenes adicionales", () => {
    expect(mismoOrigen(peticion({ origin: "https://hteoye.mx" }), { ...entorno, sitio: "https://hteoye.mx/" })).toBe(true);
    expect(mismoOrigen(peticion({ origin: "https://otro.mx" }), { ...entorno, extra: "https://a.mx, https://otro.mx" })).toBe(true);
  });

  it("rechaza otros sitios, peticiones sin Origin y http en producción", () => {
    expect(mismoOrigen(peticion({ origin: "https://malicioso.example" }), entorno)).toBe(false);
    expect(mismoOrigen(peticion({ origin: "https://h-teoye.example", "sec-fetch-site": "cross-site" }), entorno)).toBe(false);
    expect(mismoOrigen(peticion({}), entorno)).toBe(false);
    expect(mismoOrigen(peticion({ origin: "http://rama.example.app", host: "rama.example.app" }), entorno)).toBe(false);
  });
});
