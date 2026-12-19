# Episode 1 · One table, one laptop, one big problem

Mai Tadi wakes at 5 AM to buy stock, never knowing which suppliers will turn up or how good their tomatoes will be. Tino builds her a tiny database so she only calls the best suppliers who are on their way.

## What you'll learn

- Gathering requirements and writing a problem statement
- SQLite: a whole database in one file, no server
- Designing a table: columns and rows
- Primary keys: why two "Baba Chipo"s don't get mixed up
- A SQL query that **filters** (`WHERE`) and **sorts** (`ORDER BY`)
- Why everything on one laptop is a **single point of failure**

## Files

| File | What it does |
|---|---|
| `schema.sql` | Creates the `suppliers` table |
| `seed.sql` | Adds the five suppliers from the episode |
| `query.sql` | Finds who Mai Tadi should call first |

## Run it

You need [SQLite](https://www.sqlite.org/download.html). On Ubuntu or WSL2: `sudo apt install sqlite3`. On macOS it's already installed.

```bash
cd episode-01
sqlite3 tomatoes.db < schema.sql
sqlite3 tomatoes.db < seed.sql
sqlite3 -header -column tomatoes.db < query.sql
```

You should see:

```
name        phone         arrival_time
----------  ------------  ------------
Mai Nyasha  0771 000 004  06:20
Baba Chipo  0771 000 002  06:40
```

Amai Rudo drops out (quality 3), Sekuru Farai can't deliver today, and the second Baba Chipo has a quality of 2.

To start again, delete `tomatoes.db`.

## Try this

1. Add yourself as a supplier with an `INSERT` and run the query again. Do you make the list?
2. Change the query so Mai Tadi only sees suppliers arriving before 06:30.
3. What happens if you try to insert a supplier with `supplier_id` 2 again? Why?

## The catch

This all lives on Tino's laptop. When he switched it off for his exam, nobody could get the list. In Episode 2 we move it onto one server in the cloud.
