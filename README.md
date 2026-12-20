# Acovia Login

Login lobby datapack for Acovia. This pack uses one tick advancement and a single `command_poi` dispatcher.

## Command POI

Only one tick advancement remains:

```text
lobby:tick_listener/trigger_command_poi
```

It only fires when `command_poi` is not the steady state `1`, then dispatches through:

```text
lobby:hook/advancement/trigger_command_poi
```

The dispatcher revokes the advancement, materializes a score for new players, re-enables the trigger, and immediately returns after the matching command function.

### Score layout

Each feature owns a block of 32 values.

| Range | Area | Values |
|---:|---|---|
| `0..31` | Player state | `0` new; `1` initialized; `2..31` reserved |
| `32..63` | Menu | reserved |
| `64..95` | Server transfer | `64` Acovia; `65` Kasomi; `66` Create; `67` Login; `68..95` reserved |
| `96..127` | Future | reserved |

### Handlers

| Score | Handler |
|---:|---|
| `0` | `initialize_player` |
| `64` | `switch_to_acovia` |
| `65` | `switch_to_kasomi` |
| `66` | `switch_to_create` |
| `67` | `switch_to_login` |
| `2..31`, `32..63`, `68..127` | `reserved_state` |

`1` is the steady initialized state. Every other value is a one-shot hook and resets to `1` after its command function.

## Player Flow

`lobby:poi_command/initialize_player`:

1. Sets adventure mode.
2. Teleports the player to the lobby spawn.
3. Gives the Server Selector item.
4. Enables `command_poi`.
5. Sets `command_poi` to `1`.

The Server Selector is a nether star with `select_server` custom data, a zero-second `consumable`, and a `use_remainder` that returns a `select_server_temp` copy.

Right-click behavior:

1. The `consume_item` hook opens `lobby:server_select` immediately.
2. `use_remainder` replaces the used star with a `select_server_temp` copy.
3. The `inventory_changed` hook applies `lobby:rearm_selector` and restores the armed selector in the same tick.

The server buttons use `trigger command_poi set 64/65/66/67`; `67` maps to `lobby:poi_command/switch_to_login`, which resets the trigger state and shows an actionbar notice for the **Login:Currently** button. The transfer commands require:

```properties
function-permission-level=3
```

The receiving server also needs:

```properties
accepts-transfers=true
```

## Other Hooks

- `location_hook/under_border`: location-triggered, teleports players below Y=32 back to spawn. It is not a tick advancement.
- `inventory_change` / `recover_star_menu`: intentional slot-0 enforcement. If `container.0` already holds an armed or `_temp` selector, nothing is reformatted; otherwise `format_slot` clears every armed/`_temp` selector from the inventory and puts a fresh armed selector into `container.0`. Nearby dropped selectors are also removed.
- `rearm_selector`: `inventory_changed` hook that upgrades a `select_server_temp` copy back into the armed selector.
- `cycle/ensure_menu_star`: low-frequency safety check every 30 ticks; it recognizes both armed and `_temp` selectors.
- `cycle/tip`: actionbar hint every 20 ticks.
- `cycle/clear_hook`: re-arms event hooks every 1200 ticks.
- `load` calls `item/arm_selector` to re-arm `_temp` copies and force-rewrite old `select_server` selectors.
