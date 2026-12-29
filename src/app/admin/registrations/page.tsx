import { fetchAthenaEventRegs } from "@/app/actions/registrations";
import { RegistrationsBoard } from "@/components/registrations-board";
import { requireRole } from "@/lib/auth";
import { ROLE_GROUPS } from "@/lib/constants";

export const dynamic = "force-dynamic";

/** Server page rendering Athena event registrations immediately while streaming live ISTE membership stats client-side. */
export default async function AdminRegistrationsPage() {
  const [profile, athenaEvents] = await Promise.all([
    requireRole(ROLE_GROUPS.REG),
    fetchAthenaEventRegs(),
  ]);

  return (
    <RegistrationsBoard
      profile={profile}
      initialAthenaEvents={athenaEvents}
    />
  );
}
