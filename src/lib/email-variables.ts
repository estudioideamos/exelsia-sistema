export type ArchivoAviso = { nombre: string; tipo: string | null; url: string };

function escaparHtml(texto: string) {
  return texto
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

export function bloqueArchivosHtml(archivos: ArchivoAviso[]) {
  if (archivos.length === 0) return "";

  const items = archivos
    .map(
      (a) =>
        `<li style="margin:0 0 6px;">${escaparHtml(a.nombre)}${
          a.tipo ? ` <span style="color:#777777;">(${escaparHtml(a.tipo)})</span>` : ""
        }</li>`
    )
    .join("");

  return `<div style="margin:20px 0;padding:14px 18px;border:1px solid #e5e5e5;border-radius:8px;font-family:sans-serif;">
<p style="margin:0 0 10px;font-size:14px;font-weight:bold;">Documentación de tu operación</p>
<ul style="margin:0;padding-left:18px;font-size:14px;">${items}</ul>
<p style="margin:14px 0 0;"><a href="${escaparHtml(archivos[0].url)}" style="display:inline-block;background:#E02B20;color:#ffffff;text-decoration:none;padding:10px 18px;border-radius:6px;font-size:14px;font-weight:bold;">Ver y descargar en el portal</a></p>
<p style="margin:10px 0 0;font-size:12px;color:#888888;">Ingresás con tu usuario y los documentos están siempre disponibles.</p>
</div>`;
}
