import { AppTopbar } from "@/components/app-topbar";
import { MfaConfig } from "@/components/mfa-config";

export default function ConfiguracionPage() {
  return (
    <>
      <AppTopbar title="Configuración" description="Ajustes de tu cuenta" />
      <div className="flex-1 space-y-6 p-6">
        <MfaConfig />
      </div>
    </>
  );
}
