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

export function toProfileView(user: ApiUser): ProfileView {
  const displayName = user.nickname ?? `${user.firstName} ${user.lastName}`;
  return {
    id: user.id,
    displayName,
  };
}
