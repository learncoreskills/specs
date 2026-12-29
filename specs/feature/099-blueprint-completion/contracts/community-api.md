# Community API (US6)

Base `/api/community`. JSON. No cookies. `Authorization: Bearer <playerId>` for own-profile calls.

| Method and path | Body | Result |
|---|---|---|
| POST `/players` | `{ country?: "FR" }` | 201 `{ playerId, nickname }` |
| PATCH `/players/me` | `{ country?, newNickname?: true }` | 200 `{ nickname, country }` |
| PUT `/players/me/cards` | `{ cards: string[] }` (adds only, max 500) | 200 `{ totalCards }` |
| DELETE `/players/me` | | 204, profile and cards removed |
| GET `/cards` | | `{ "<cardId>": playersCount }`, cached 1 hour |
| GET `/leaderboard?country=FR` | | `{ top: [{ nickname, country, totalCards }], me?: { rank } }`, top 100 |
| GET `/countries` | | `[{ country, players, totalCards }]` |

Errors: 400 invalid or unknown card id, 401 unknown player, 413 too large, 429 rate limited. Unknown fields are refused.
Separate: POST `/api/count` `{ event: "game_start"|"game_end"|"error", subject, activity }` returns 204; stores counts only.
