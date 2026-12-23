# Data

Options save on the account, in `DruidicManalyzerDB`. A character with Character Specific Settings on uses its own, in `DruidicManalyzerCharDB`.

- `DruidicManalyzerDB.enabled`: `true` by default. Off hides the line.
- `DruidicManalyzerDB.alwaysShow`: `false` by default. On keeps the line solid at full mana.
- `DruidicManalyzerCharDB.characterSettings`: `false` by default. On uses this character's `settings`.
- `DruidicManalyzerCharDB.settings`: the same options as the account's. It is missing until Character Specific Settings is first turned on, and stays when it is turned off.

The toolkit keeps these beside them.

- `DruidicManalyzerDB.log`, `logLevel`: the log, one text a session, and the kind of build that wrote it.
- `DruidicManalyzerDB.characters`: how many characters were numbered for the log.
- `DruidicManalyzerCharDB.character`: this character's number in the log.
- `schema`, in both tables: the saved data's version.

A working build's log names the character, and numbers none. A beta's and a release's log write the number in place of the name.
