# tether-demo-warehouse

A mock data team's warehouse repo, used to demonstrate [Tether](https://github.com/rushibhosalepro/tether)
on **real pull requests**.

This repo is deliberately ordinary: a handful of dbt models (`orders`, `customers`,
`products`) and the feature-engineering SQL that turns them into ML features. It is the kind of
repo where someone drops a column on a Friday and quietly breaks a model that has been serving
predictions since March.

Tether guards its pull requests. Open a PR that changes a column, and Tether:

1. walks DataHub lineage from the changed column into the production ML layer,
2. fails the `tether` status (greying out merge) if a serving model still reads that column,
3. comments with the model, its owner, and a link to the incident it filed in DataHub.

## See it on real PRs

Look at the [Pull Requests](../../pulls?q=is%3Apr) tab. Each PR drops one column:

| PR | Change | Tether |
|---|---|---|
| drop `orders.discount_pct` | a serving churn model reads it | 🔴 blocked |
| drop `orders.quantity` | a serving pricing model reads it | 🔴 blocked |
| drop `products.unit_cost` | a serving pricing model reads it | 🔴 blocked |
| drop `orders.status` | nothing reads it | 🟢 safe to merge |

The verdicts are produced by walking a live DataHub graph, not by anything hard-coded in this
repo. The tool, the tests, and the write-back logic live in
[rushibhosalepro/tether](https://github.com/rushibhosalepro/tether).
