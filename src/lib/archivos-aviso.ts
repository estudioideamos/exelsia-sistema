import type { SupabaseClient } from "@supabase/supabase-js";
import type { ArchivoAviso } from "@/lib/email-variables";
import { urlOperacionPortal } from "@/lib/site";

// Documentos de la operación de las categorías indicadas, con el link al portal.
export async function archivosParaTipos(
  supabase: SupabaseClient,
  operacionId: string,
  tipos: string[],
  desde?: string | null
): Promise<ArchivoAviso[]> {
  if (tipos.length === 0) return [];

  let consulta = supabase
    .from("archivos_cliente")
    .select("nombre_archivo, tipo")
    .eq("operacion_id", operacionId)
    .in("tipo", tipos);
  if (desde) consulta = consulta.gt("created_at", desde);
  const { data: archivos } = await consulta.order("created_at");

  const url = urlOperacionPortal(operacionId);
  return (archivos ?? []).map((archivo) => ({
    nombre: archivo.nombre_archivo as string,
    tipo: (archivo.tipo as string | null) ?? null,
    url,
  }));
}
