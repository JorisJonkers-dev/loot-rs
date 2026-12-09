# Group violations: soft by default, hard with `--strict-groups`

LOOT sorts by groups. A plugin's group is a hint about where it belongs: group `Late` with `after: [Early]` means
plugins in `Late` should load after plugins in `Early`. `loot-rs check` does not sort; it reports where the load
order you give it disagrees with those hints.

## The two modes

| | Default (soft) | `--strict-groups` (hard) |
| --- | --- | --- |
| Group order violation | `note group order: ...` | `VIOLATION group order: ...` |
| Plugin in a group the masterlist does not define | `note undefined group: ...` | `VIOLATION undefined group: ...` |
| Counted in `Hard violations` and in the exit code | no | yes |
| Exit code with only group findings | `0` | `1` |
| JSON (`--json`) | `"hard":false` | `"hard":true` |
| Library | `check::Options { strict_groups: false }` (the default) | `check::Options { strict_groups: true }` |

The text of a finding is the same in both modes; only its severity changes. Requirements (`req`), incompatibilities
(`inc`) and load-after (`after`) violations are always hard.

## Masters and non-masters

A plugin with the master flag (an `.esm`, or an `.esp` whose header sets the flag) loads before every plugin without
it, whatever their groups: LOOT sorts the two kinds in separate graphs and joins them, masters first. A group
relation between a master and a non-master is therefore never a rule, and neither `check` nor `sort` reports one: a
master in `default` that loads before a non-master in `Fixes` is in its right place. Group order is checked among the
masters, and among the non-masters. Tests: `a_master_in_a_later_group_loads_before_non_masters_without_a_group_note`,
`group_order_is_still_checked_among_non_masters`, `group_order_is_still_checked_among_masters` and
`masters_in_default_before_fixes_and_early_non_masters_get_no_group_note` in `src/check_tests.rs`;
`a_master_in_a_later_group_is_no_dropped_group_rule_and_gets_no_note` in `src/api_tests.rs`.

## Why soft is the default

In LOOT a group edge is a preference that yields. LOOT drops a group edge when it would contradict a master
relationship, a `after` or a `req` edge, or when it would create a cycle. `loot-rs` does not implement that
dropping (see [COMPATIBILITY.md](COMPATIBILITY.md)), so it can report a group order that LOOT itself would not
enforce. Failing a build or a mod-manager profile on that would be a false alarm, so by default a group finding is a
note and the exit code stays `0`.

## When to use `--strict-groups`

When the question is "does this load order follow the masterlist's groups exactly", for example to gate a profile
in a script, and you accept that an edge LOOT would have dropped is reported as a violation. Read the finding: the
two plugins and their groups are named, so a clash with a master or `after` edge is easy to see.

```sh
loot-rs check --masterlist masterlist.yaml --plugins plugins.txt --data Data --strict-groups; echo $?
```

## Tests

Golden cases `group_soft` (note, exit 0), `group_strict` (the same input with `--strict-groups`: violation,
exit 1), `group_undefined`, `group_ok`, `group_cycle`; unit tests `strict_groups_make_group_violations_hard` and
`an_undefined_group_is_noted_and_hard_only_when_strict` in `src/check_tests.rs`.

## Not decided

Whether `--strict-groups` should one day apply LOOT's edge dropping first. That needs the master flags of the
plugins and the `after` and `req` edges in one graph, which is the sorter's job (see the library API work).
