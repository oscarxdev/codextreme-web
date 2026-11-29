import { defineConfig } from "astro/config";
import react from "@astrojs/react";
import tailwindcss from "@tailwindcss/vite";
import sitemap from "@astrojs/sitemap";

export default defineConfig({
  site: "https://www.codextreme.es",
  i18n: {
    defaultLocale: "en",
    locales: ["es", "en"],
    routing: {
      prefixDefaultLocale: false,
    },
  },
  output: "static",
  integrations: [
    react(),
    sitemap({
      i18n: {
        defaultLocale: "en",
        locales: {
          en: "en",
          es: "es",
        },
      },
    }),
  ],
  // `host: true` permite exponer el servidor de desarrollo en el contenedor.
  // `allowedHosts` nunca debe ser `true`: desactiva la protección contra
  // DNS rebinding. Añade aquí el dominio de cualquier túnel/preview que uses.
  server: {
    host: true,
    allowedHosts: ["localhost", "127.0.0.1", "codextreme.es", "www.codextreme.es"],
  },
  vite: {
    plugins: [tailwindcss()],
  },
});
