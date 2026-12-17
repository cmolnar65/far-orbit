# Far Orbit Exchange

Far Orbit Exchange is an original BSD-2-Clause space-trading BBS door for PHP CLI. Captains share 32 markets across four regions, haul cargo between ports, and get 20 flight turns per UTC day. A jump uses one turn. Ports replenish four units of their specialty export per UTC day, up to 24 units. They consume up to four units of each import per day. Longwake Depot imports all three commodities. Missed days are applied together when a caller next checks a market or trades. Each port starts from its own base prices. For every four units the stock differs from 24, the bid and ask move one credit, up to six credits in either direction. Scarcity raises prices and surplus lowers them. Trades, location, and balances persist in SQLite as each action completes.

## Install on Fido For WordPress

Install PHP 8.1 or newer with PDO SQLite enabled. The executable uses `/usr/bin/php`. On Debian and Ubuntu, install `php-cli` and `php-sqlite3`. From the project checkout, run:

```sh
./scripts/install.sh --source /path/to/far-orbit
```

The installer uses `sudo` for the filesystem changes. Run it again from an updated checkout to replace the executable while preserving saved games.

Add and enable this card in **CM-FidoPacket → Door Settings**. The executable path is relative to `/opt/cm-fido/doors`. Fido creates the per-card state directory beneath `/var/lib/cm-fido-doors`.

| Setting | Value |
| --- | --- |
| Name | Far Orbit Exchange |
| Executable path | `far-orbit-exchange/far-orbit-exchange` |
| Launcher | Standard I/O with DOOR32.SYS |
| Terminal mode | ANSI and text |
| Encoding | UTF-8 |
| Time limit | 10 minutes |
| JSON argument list | `["{dropfile}", "{state}", "{mode}"]` |

Approved callers can open the door from the Node menu using Telnet or SSH. Enter `map` to see every sector with its specialty and jump connections. The map marks your current sector with `*` and reachable neighbors with `+`. Enter `route 320` or `R 320` to display a shortest route and its cost in turns. Planning a route does not move your ship. Enter `market` to see prices, `jump 20` to fly from sector 10, and `quit` to return to Doors.

### In-game help

Enter `HELP` (or `H`) for the game goals and topic index. `HELP START` walks through a first trip from Morrow Anchorage to Halcyon Shelf. `HELP COMMANDS` lists all commands and shortcuts. Other topics cover trading, travel and upgrades, port freight, player requests, bids, bonuses, dispatch and messages, and rankings. The guide is available in both terminal modes.

### Planning and progression

- `TRADEPLAN ICE` shows profitable one-way trips from your port, ranked by estimated profit per flight turn. The available load accounts for market stock, credits, and free holds including freight reservations. Check live quotes before trading.
- `BOARD DISTANCE`, `BOARD PAYOUT`, and `BOARD BONUS` sort player freight by travel turns, potential pay, or bonus timing. Add `REACHABLE` or `READY` to filter by available turns, or by available turns and cargo already aboard.
- `PROGRESS` shows your first profitable market sale, first delivery, first upgrade, and visits to the four regions. Visits and purchase costs start being recorded with this update. Existing delivery and upgrade records count.
- `EVENTS` shows the current regional price event. One event runs for a UTC day every three days, rotating between an optical glass shortage, a water ice surplus, and fiber demand.
- `REFIT` at Longwake Depot lists ship configurations. Courier trades four holds for four more daily turns. Freighter adds four holds and uses four fewer daily turns. Standard restores baseline capacity and turns. A refit costs 160 credits, changes holds immediately, and sets the turn allowance at the next UTC reset. You can refit once per UTC day.

Use `HELP TRADEPLAN`, `HELP BOARD`, `HELP PROGRESS`, `HELP EVENTS`, or `HELP SHIPS` for details in the door.

### Shipyard and shortcuts

Longwake Depot in sector 40 has a shipyard. Enter `shipyard` (`Y`) to see your capacity and the next price or `upgrade` (`U`) to request a purchase. Captains start with 12 cargo units. Upgrading to 18 costs 120 credits, and upgrading from 18 to 24 costs 240 credits.

Shortcuts are case-insensitive. Use `S` for status, `M` for map, `P` for market, `J` for jump, `R` for route, `B` for buy, `E` for sell, `Y` for shipyard, `U` for upgrade, `H` for help, and `Q` to quit.

### Trading routes

For a short run, buy water ice at Morrow Anchorage (10) and sell it at Halcyon Shelf (30) via Kite Array (20). At baseline prices, the spread is one credit per unit over two jumps. For a longer haul, buy optical glass at Halcyon Shelf (30) and take it to Aster Observatory (320). At baseline prices, the spread is 20 credits per unit. Check live quotes at each port because stock changes the price.

### Freight contracts

Enter `freight` (`F`) to view offers at your port or check your active delivery. Offers list the destination, required holds, payout, and shortest travel time in flight turns. For example, at Morrow Anchorage (10), enter `A 1` and confirm to reserve four holds for a delivery to Kite Array (20). Jump there and enter `deliver` (`D`) to collect 12 credits.

Each captain can carry one contract across sessions. Reserved holds reduce the space available for market purchases. Use `abandon` (`X`) and confirm to release the holds and forfeit the payout. Offers are repeatable and have no deadlines. Longwake Depot (40), Plover Terminal (160), and Aster Observatory (320) offer longer jobs for upgraded ships.

### Player requests

Use `board` (`O`) to see open requests and your own requests or claims. At the port where you want delivery, enter a command such as `W OPTICAL GLASS 6 90`. After confirmation, the game holds 90 credits and reserves six cargo holds for your request. Each captain can post one outstanding request.

A hauler uses `claim` (`C`) with the request number, acquires the commodity through the market, and takes the full quantity to the posted port. `handoff` (`G`) with the request number transfers the cargo directly into the requester's reserved holds, even if the requester is offline, and pays the hauler. The hauler can reopen the request with `release` (`V`). The requester can refund the payout and free the reserved holds with `cancel` (`Z`) while the request is unclaimed. These jobs share the delivery ranking with the built-in freight offers.

Claims expire after 72 hours. An expired claim reopens the request with the payout and reserved holds intact. The requester can then cancel for a refund, and the former hauler keeps any market cargo. Claims already active when this version first opens the database get a fresh 72-hour window.

Use `dispatch` (`I`) for your posted request and claims, the shortest travel cost from your sector, goods still needed for each claim, and the expiry time. Delivery and payout notices appear on the next call. The captain's log retains the activity afterward.

The requester and current hauler can exchange private notes. Use `MESSAGE 12 Cargo acquired.` to send a note and `MESSAGES 12` to read the conversation and clear its unread count. Notes use up to 52 printable ASCII characters. Login shows the total unread count, and dispatch shows the count for each request. The conversation ends on handoff, release, or expiry. A new claim starts with an empty conversation.

To invite competing bids, add `BIDS` to a post, for example `POST ICE 2 50 BIDS`. The game holds the maximum payout. Named captains can submit one bid per round with `BID 12 35`. The requester uses `BIDS 12` to compare prices and delivery records, then `AWARD 12 4` to accept bid number 4. Awarding immediately refunds the difference and starts the 72-hour claim and private conversation. A released or expired award reopens bidding at the amount still held, with a fresh set of bids. Posts without `BIDS` stay available for immediate claims.

Add `BONUS CREDITS HOURS` to either kind of request. For example, `POST ICE 2 50 BIDS BONUS 15 6` holds 65 credits. The six-hour bonus window starts when a bid is awarded or a fixed-price job is claimed. Choose from 1 to 71 hours. The handoff must occur before the bonus deadline to earn the extra credits. A later handoff on an active claim pays the base amount and refunds the bonus. Canceling an unclaimed request refunds both amounts. Release or claim expiry keeps the bonus funded and restarts its window on the next assignment. The board shows the offered bonus, and dispatch shows its deadline alongside the claim deadline and travel cost.

### Captain's log and rankings

Use `log` (`L`) to see your last ten trades, freight deliveries, and cargo upgrades, including the port and the change in credits. Log times are UTC. New entries start with the first action after this update.

Use `rankings` (`T`) for separate top-ten lists by current credits and completed deliveries. To appear on the board, choose a public name with a command such as `N Captain Vega`. Names are unique regardless of case, and the board displays the chosen name. Existing credits carry forward. Only new deliveries count toward the delivery ranking.

Existing games keep their player records, cargo, and market inventory when upgraded. Older saves start with 12 cargo units. Daily market updates start from the date the upgraded door first opens the database.

## Run on another BBS

Pass a per-session DOOR32.SYS file, an existing writable state directory, and `ansi` or `text`. Connect the game's stdin and stdout to the caller. Line 5 of the dropfile must contain a stable positive numeric caller record. Give each game universe its own state directory. Back up that directory while the door is idle to preserve the universe.

```sh
./far-orbit-exchange /path/to/door32.sys /path/to/exchange-state text
```
