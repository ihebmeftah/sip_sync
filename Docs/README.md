# Docs

Product and feature documentation for Sip Sync. Update these pages when behavior changes. Feature list is **not frozen**.

## Product

- [User guide](user-guide.md) — how to use every app and feature
- [Overview](product-overview.md)
- [Architecture](architecture.md)

## Features

Statuses were checked against the server and app code on 2027-01-01.

- **Finished** — what the feature page describes is in the server and the apps.
- **In progress** — usable, with parts still missing. They are listed under [Still missing](#still-missing).
- **To do** — planned in the [overview](product-overview.md), with no code yet.

| Feature | Status | Doc |
| --- | --- | --- |
| Backoffice console | Finished | [backoffice-console](features/backoffice-console.md) |
| Operations shell (management) | Finished | [ops-shell](features/ops-shell.md) |
| Building & multi-location | Finished | [buildings](features/buildings.md) |
| Customer discovery | Finished | [customer-discovery](features/customer-discovery.md) |
| Floor tables | Finished | [tables](features/tables.md) |
| Table QR stickers & scan | Finished | [table-qr](features/table-qr.md) |
| Employee access profiles | Finished | [employee-access](features/employee-access.md) |
| Cash register | Finished | [cash-register](features/cash-register.md) |
| Management dashboard | Finished | [dashboard](features/dashboard.md) |
| Reservations | Finished | [reservations](features/reservations.md) |
| Authentication & identities | In progress | [authentication](features/authentication.md) |
| Employee management | In progress | [employees](features/employees.md) |
| Menu & inventory | In progress | [menu-inventory](features/menu-inventory.md) |
| Order management | In progress | [orders](features/orders.md) |
| Real-time notifications | In progress | [notifications](features/notifications.md) |
| Packs | In progress | [packs](features/packs.md) |
| Statistics & analytics | In progress | [statistics](features/statistics.md) |
| Venue order reports | To do | — |
| Employee performance | To do | — |
| Automatic order close at closing time | To do | — |

### Still missing

**Authentication & identities**

- [ ] Email the owner's password reset code. No mail service is connected, so in production the code only reaches the server log.
- [ ] Stop writing reset codes to the production log once email works.
- [ ] Forgot password for customers.
- [ ] Limit repeated sign-in and reset-code attempts.
- [ ] Session refresh. A refresh token is issued, but no endpoint accepts it, so everyone signs in again after 30 days.

**Employee management**

- [ ] Let the owner reset an employee's password. The sign-in screen tells staff to ask their manager, but the manager can only set a password when creating the account.

**Menu & inventory**

- [ ] Edit an ingredient (name, unit, threshold). Today it can only be created, restocked, or deleted.
- [ ] Delete or hide a category or an article. Both can only be created and edited.
- [ ] Low-stock count or alert. Low stock is only a badge in the ingredient list; the counters cover ingredients at zero.
- [ ] Live stock updates on the ingredients screen. It changes only when the list reloads.

**Order management**

- [ ] Pay a whole order in one action from the order detail. Lines are paid one by one there. Dragging a table card to the payed column pays the group, but that column exists only when strict workflow is off.

**Real-time notifications**

- [ ] Alert the kitchen and staff about a new order. The order board updates live, but no alert is stored or shown. Staff are alerted only about reservations.
- [ ] Choose which alerts an access profile receives.
- [ ] Reconnect after the live connection drops. The apps do not listen again until the screen or session is reloaded.
- [ ] Push notifications while the app is closed.

**Packs**

- [ ] Cancel or change a paid plan. A venue on a paid plan must wait until the term ends.
- [ ] Let an owner buy or upgrade a plan. The Upgrade screen only shows the plans, and the change goes through support.

**Statistics & analytics**

- [ ] Venue revenue and order reports (see To do). Only the backoffice platform totals exist.
- [ ] Employee performance (see To do).

### Test coverage

The server has integration tests for every feature above that has endpoints. The apps have few tests: the customer app covers the cart, order history, venue page, and QR payload, management covers only the order day filter, and backoffice has none.
