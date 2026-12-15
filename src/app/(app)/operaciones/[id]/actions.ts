"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import type { EstadoOperacion } from "@/lib/mock-data";

// El estado es un dato interno de seguimiento. Los avisos al cliente salen por evento
// (apertura, fechas, anticipos, oficialización, entrega y facturación), no por estado.
export async function actualizarEstadoOperacion(operacionId: string, nuevoEstado: EstadoOperacion) {
  const supabase = await createClient();

  const {
    data: { user },
  } = await supabase.auth.getUser();

  const { data: anterior } = await supabase
    .from("operaciones")
    .select("estado")
    .eq("id", operacionId)
    .maybeSingle();

  const { error } = await supabase
    .from("operaciones")
    .update({ estado: nuevoEstado })
    .eq("id", operacionId);

  if (error) throw error;

  await supabase.from("operacion_estado_historial").insert({
    operacion_id: operacionId,
    estado_anterior: anterior?.estado ?? null,
    estado_nuevo: nuevoEstado,
    changed_by: user?.id ?? null,
  });

  revalidatePath(`/operaciones/${operacionId}`);
  revalidatePath("/operaciones");
  revalidatePath("/dashboard");
}

export async function guardarNotasInternas(operacionId: string, comentarios: string) {
  const supabase = await createClient();
  const { error } = await supabase
    .from("operaciones")
    .update({ comentarios: comentarios.trim() || null })
    .eq("id", operacionId);
  if (error) throw error;
  revalidatePath(`/operaciones/${operacionId}`);
}
