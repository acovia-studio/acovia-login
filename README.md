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
| `32..63` | Menu | `32` restore the selector; `33..63` reserved |
| `64..95` | Server transfer | `64` Acovia; `65` Kasomi; `66..95` reserved |
| `96..127` | Future | reserved |

### Handlers

| Score | Handler |
|---:|---|
| `0` | `initialize_player` |
| `32` | `restore_menu_star` |
| `64` | `switch_to_acovia` |
| `65` | `switch_to_kasomi` |
| `2..31`, `33..63`, `66..127` | `reserved_state` |

`1` is the steady initialized state. Every other value is a one-shot hook and resets to `1` after its command function.

## Player Flow

`lobby:poi_command/initialize_player`:

1. Sets adventure mode.
2. Teleports the player to the lobby spawn.
3. Gives the Server Selector item.
4. Enables `command_poi`.
5. Sets `command_poi` to `1`.

The Server Selector is a nether star with `select_server` custom data.

Right-click behavior:

1. The `consume_item` hook opens `lobby:server_select` immediately.
2. It sets `command_poi` to `32`.
3. The single tick advancement dispatches `restore_menu_star`, which restores the selector item.

The server buttons use `trigger command_poi set 64/65`. The transfer commands require:

```properties
function-permission-level=3
```

The receiving server also needs:

```properties
accepts-transfers=true
```

## Other Hooks

- `location_hook/under_border`: location-triggered, teleports players below Y=32 back to spawn. It is not a tick advancement.
- `inventory_change`: recovers a missing Server Selector.
- `cycle/ensure_menu_star`: low-frequency safety check every 30 ticks.
- `cycle/tip`: actionbar hint every 20 ticks.
- `cycle/clear_hook`: re-arms event hooks every 1200 ticks.
