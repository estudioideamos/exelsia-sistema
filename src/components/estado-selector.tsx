"use client";

import { useState, useTransition } from "react";
import { toast } from "sonner";
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { ESTADOS, type EstadoOperacion } from "@/lib/mock-data";
import { actualizarEstadoOperacion } from "@/app/(app)/operaciones/[id]/actions";

export function EstadoSelector({
  operacionId,
  estadoActual,
}: {
  operacionId: string;
  estadoActual: EstadoOperacion;
}) {
  const [estado, setEstado] = useState(estadoActual);
  const [isPending, startTransition] = useTransition();

  function handleChange(value: EstadoOperacion | null) {
    if (!value || value === estado) return;
    const anterior = estado;
    setEstado(value);

    startTransition(async () => {
      try {
        await actualizarEstadoOperacion(operacionId, value);
        toast.success(`Estado actualizado a "${ESTADOS[value].label}"`);
      } catch (err) {
        setEstado(anterior);
        toast.error("No se pudo actualizar el estado", {
          description: err instanceof Error ? err.message : undefined,
        });
      }
    });
  }

  return (
    <Select value={estado} onValueChange={handleChange} disabled={isPending}>
      <SelectTrigger className="w-56">
        <SelectValue placeholder="Cambiar estado">
          {(value: EstadoOperacion) => ESTADOS[value]?.label ?? "Cambiar estado"}
        </SelectValue>
      </SelectTrigger>
      <SelectContent>
        {Object.entries(ESTADOS).map(([key, { label }]) => (
          <SelectItem key={key} value={key}>
            {label}
          </SelectItem>
        ))}
      </SelectContent>
    </Select>
  );
}
