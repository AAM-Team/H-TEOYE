import { defineConfig } from "vitest/config";
import { fileURLToPath } from "node:url";

export default defineConfig({
  resolve: {
    alias: {
      "@": fileURLToPath(new URL("./src", import.meta.url)),
      // Los módulos del servidor importan «server-only»; en las pruebas se sustituye por un módulo vacío.
      "server-only": fileURLToPath(new URL("./tests/soporte/server-only.ts", import.meta.url)),
    },
  },
  test: { environment: "node", include: ["tests/**/*.test.ts", "tests/**/*.test.tsx"], setupFiles: ["tests/soporte/dom.ts"] },
});
