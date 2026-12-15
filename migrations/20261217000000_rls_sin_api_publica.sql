-- Generado desde prisma/migrations/20261217000000_rls_sin_api_publica con npm run db:amplify. No lo edites a mano.
-- Seguridad para la base de datos administrada de AWS Amplify (Gen 3).
-- Amplify expone las tablas de "public" por su API de datos sólo si una migración les da permisos (GRANT) a los
-- roles «anon» o «authenticated». H-TEOYE no usa esa API: el servidor se conecta como dueño de las tablas, que no
-- está sujeto a RLS. Se activa RLS en todas las tablas y no se crea ninguna política ni permiso: así nadie puede
-- leerlas ni escribirlas desde el navegador con la clave pública. En PostgreSQL local no cambia nada.
DO $$
DECLARE t record;
BEGIN
  FOR t IN SELECT tablename FROM pg_tables WHERE schemaname = 'public' AND tablename <> '_prisma_migrations' LOOP
    EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', t.tablename);
  END LOOP;
END $$;
