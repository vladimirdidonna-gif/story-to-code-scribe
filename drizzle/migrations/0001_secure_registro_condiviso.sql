ALTER TABLE public.registro_condiviso ADD COLUMN IF NOT EXISTS owner_id uuid DEFAULT auth.uid();
CREATE INDEX IF NOT EXISTS registro_condiviso_owner_idx ON public.registro_condiviso(owner_id);
DROP POLICY IF EXISTS "Accesso condiviso per utenti autenticati" ON public.registro_condiviso;
CREATE POLICY "proprietario legge" ON public.registro_condiviso FOR SELECT TO authenticated USING (owner_id = (select auth.uid()));
CREATE POLICY "proprietario inserisce" ON public.registro_condiviso FOR INSERT TO authenticated WITH CHECK (owner_id = (select auth.uid()));
CREATE POLICY "proprietario aggiorna" ON public.registro_condiviso FOR UPDATE TO authenticated USING (owner_id = (select auth.uid())) WITH CHECK (owner_id = (select auth.uid()));
CREATE POLICY "proprietario elimina" ON public.registro_condiviso FOR DELETE TO authenticated USING (owner_id = (select auth.uid()));
CREATE OR REPLACE FUNCTION public.leggi_condiviso(_k text) RETURNS text
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT v FROM public.registro_condiviso WHERE k = _k LIMIT 1
$$;
REVOKE EXECUTE ON FUNCTION public.leggi_condiviso(text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.leggi_condiviso(text) TO authenticated, service_role;