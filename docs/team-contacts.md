# MMC team contacts

Reference list for app configuration (notification recipients, onboarding, support).
Keep this file in sync with the `teamMembers` array in `src/components/MMCCalendar.tsx`
and with the email environment variables in `.env` / Vercel.

| ID | Name                  | Email                        | Notes                                   |
|----|-----------------------|------------------------------|-----------------------------------------|
| 1  | Courtney Wright       | couwright@atlasinstitute.ca  |                                         |
| 2  | Ghislain Girard       | ghgirard@atlasinstitute.ca   | Admin (web operations)                  |
| 3  | Joy Pavelich          | —                            | Not included in vacation emails         |
| 4  | Krystle Kung          | kkung@atlasinstitute.ca      |                                         |
| 5  | Lori-Anne Knarr       | lknarr@atlasinstitute.ca     | Auth profile: Lori-Anne Thibault        |
| 6  | Meg McLean            | memclean@atlasinstitute.ca   | Auth profile: Meagan McLean             |

## Where these are used

- `MMC_VACATION_EMAILS` — everyone above except Joy. Automatic email sent when a
  Vacation entry is created.
- `MMC_NOTIFICATION_EMAILS` — recipients for the "Notify everyone" checkbox.
  Falls back to `MMC_ADMIN_EMAILS` (Ghislain) when empty.
- `api/send-task-notification.js` — contains the same defaults so the feature works
  even if an env var is missing.

## Adding a team member

1. Add them to `teamMembers` in `src/components/MMCCalendar.tsx` (ID, name, role, avatar, color).
2. Add them to `MMC_VACATION_EMAILS` and/or `MMC_NOTIFICATION_EMAILS` in Vercel
   (Production + Preview) and `.env.example`.
3. Update this table.
