1) Active Record vs. Repository Pattern
Understanding these two patterns is key to managing how our application talks to the database.

Active Record Pattern
The Concept: The Model is an "all-in-one" object. It carries both the Data and the Persistence Logic (how to save/find itself).

In Rails: Each Model class corresponds to a table, and each instance corresponds to a row.

Pros: Extremely fast to develop (Rapid Development) and very intuitive.

Cons: Can lead to "Fat Models" where business logic and database logic become tangled.

Repository Pattern
The Concept: A mediating layer (the "Repository") sits between the domain and the data mapping layers. The Model is just data; the Repository handles the querying.

Pros: Better separation of concerns, easier to Unit Test (by mocking the repository), and more flexible if you switch data sources.

Cons: Adds complexity and requires more "boilerplate" code.

The Verdict: Active Record is the Rails way—it’s perfect for most web applications due to its speed and simplicity. The Repository Pattern is usually reserved for massive, complex enterprise systems that require strict decoupling.


2) Database Migrations
Migrations act as "Version Control" for our database schema. Instead of sharing SQL dumps, we share ruby files that define changes.

Key Benefits:
1-Version Control: Tracks every change (adding tables, removing columns) over time.

2-Team Collaboration: Ensures every developer is working with the exact same database structure.

3-Safety: Provides an easy way to undo changes if something goes wrong.

Essential Commands:
. rails db:migrate: Applies all pending changes to the database.

. rails db:rollback: Reverts the very last migration performed.

. rails g migration Name: Generates a new migration file template.