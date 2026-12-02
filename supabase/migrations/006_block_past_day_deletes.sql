-- Los usuarios no admin no pueden borrar días que ya han pasado.
-- Los admin siguen pudiendo (política "Admin delete day_entries").
DROP POLICY IF EXISTS "Own delete day_entries" ON day_entries;

CREATE POLICY "Own delete day_entries" ON day_entries
  FOR DELETE TO authenticated
  USING (
    member_id = (SELECT id FROM team_members WHERE email = auth.jwt() ->> 'email')
    AND date >= (now() AT TIME ZONE 'Europe/Madrid')::date
  );
