export type ApiUser = {
  id: string;
  firstName: string;
  lastName: string;
  nickname?: string;
};

export type ProfileView = {
  id: string;
  displayName: string;
};

function normalizeNickname(nickname?: string): string | null {
  if (!nickname) {
    return null;
  }

  const trimmed = nickname.trim();
  return trimmed.length > 0 ? trimmed : null;
}

export function toProfileView(user: ApiUser): ProfileView {
  const preferred = normalizeNickname(user.nickname);
  const displayName = preferred.toUpperCase();

  return {
    id: user.id,
    displayName,
  };
}
