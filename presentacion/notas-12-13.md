# Láminas 12 y 13: frases para decir en voz alta

No forman parte de la presentación. Cada frase está respaldada por el repositorio, la configuración de Kiro
o la skill aws-amplify; al final se indica qué se descartó por no poder sustentarlo.

## Lámina 12 · Kiro en acción

1. **Agilizó el desarrollo.** El agente de Kiro trabajó dentro del repositorio: escribió el código y lo probó,
   por ejemplo la importación de los 196 trámites del catálogo con su propia verificación (`verificar:catalogo`).
2. **Apoyó la planificación.** Un archivo de *steering* (`.kiro/steering/aws-starter-rules.md`) le fijó las reglas
   del proyecto, como una sola región y confirmar antes de tocar producción, y el trabajo se ordenó por fases
   en `docs/FASES.md`.
3. **Facilitó resolver problemas.** Kiro corrió las revisiones y corrigió lo que encontraron: tipos, lint, pruebas,
   revisión visual y de accesibilidad con Playwright y axe, y una vulnerabilidad crítica de `npm audit`.
4. **Impulsó la productividad.** Las *skills* le dieron conocimiento listo para usar: la de AWS Amplify guió el
   despliegue y las de diseño esta presentación; un *hook* al iniciar cada sesión las mantiene actualizadas y el
   servidor MCP de AWS le da la documentación oficial.

## Lámina 13 · AWS Amplify

1. **Teníamos que llegar rápido.** Con un solo archivo (`amplify.jsonc`) y `aws amplifygen3 deploy`, Amplify sube el
   código, lo construye en su servicio con el adaptador de Next.js y entrega la URL.
2. **Todo en un solo lugar.** Cada entorno, `preview` y `production`, tiene su propia base PostgreSQL, y cada
   despliegue aplica las migraciones de `migrations/`.
3. **Menos cosas que operar.** No administramos servidores, VPC ni grupos de seguridad; el HTTPS con certificado y el
   firewall administrado (reglas de AWS WAF) vienen activos por omisión.

**¿Por qué no ECS o Lambda? (unos 20 segundos)**
«Con ECS habríamos tenido que definir imágenes, servicios, balanceador y red; con Lambda, empaquetar Next.js y
resolver la base de datos por separado. Para un prototipo de hackathon, Amplify ya traía esas piezas armadas.
Si la plataforma crece y necesitamos más control, podemos evolucionar hacia ellas.»

**Limitación, con honestidad:** Amplify Gen 3 es la generación más reciente de Amplify y nos da menos control sobre
la infraestructura que armarla nosotros con ECS o Lambda.

## Lo que se descartó

- **Specs de Kiro:** el repositorio no tiene `.kiro/specs`, así que no se mencionan.
- **Hooks como ayuda directa al código:** el único hook actualiza las skills de AWS; no revisa ni genera código.
- **Cifras de tiempo, de costo o de commits:** se quitaron de las láminas por indicación tuya.
