
postgres=# select*from users;
 id |  name
----+--------
  1 | john
  2 | sara
  3 | ali
  4 | rish
  5 | adwaid
(5 rows)


postgres=# select*from orders;
 user_id | product | amount | id
---------+---------+--------+----
       1 | laptop  |  12000 |  1
       2 | phone   |    800 |  2
       3 | book    |     50 |  3
       1 | tablet  |    300 |  4
       3 | tv      |  30000 |  5
(5 rows)


postgres=# insert into users(name)
postgres-# values ('teena');
INSERT 0 1
postgres=# select*from users;
 id |  name
----+--------
  1 | john
  2 | sara
  3 | ali
  4 | rish
  5 | adwaid
  6 | teena
(6 rows)

--perform join operations--

postgres=# select u.name,o.user_id
postgres-# from users u
postgres-# inner join orders o on u.id=o.user_id;
 name | user_id
------+---------
 john |       1
 sara |       2
 ali  |       3
 john |       1
 ali  |       3
(5 rows)


postgres=# select * from users u
postgres-# inner join orders o on u.id=o.user_id;
 id | name | user_id | product | amount | id
----+------+---------+---------+--------+----
  1 | john |       1 | laptop  |  12000 |  1
  2 | sara |       2 | phone   |    800 |  2
  3 | ali  |       3 | book    |     50 |  3
  1 | john |       1 | tablet  |    300 |  4
  3 | ali  |       3 | tv      |  30000 |  5
(5 rows)


postgres=# select * from users u
postgres-# left join orders o on u.id=o.user_id;
 id |  name  | user_id | product | amount | id
----+--------+---------+---------+--------+----
  1 | john   |       1 | laptop  |  12000 |  1
  2 | sara   |       2 | phone   |    800 |  2
  3 | ali    |       3 | book    |     50 |  3
  1 | john   |       1 | tablet  |    300 |  4
  3 | ali    |       3 | tv      |  30000 |  5
  5 | adwaid |         |         |        |
  6 | teena  |         |         |        |
  4 | rish   |         |         |        |
(8 rows)


postgres=# select * from users u
postgres-# right join orders o on u.id=o.user_id;
 id | name | user_id | product | amount | id
----+------+---------+---------+--------+----
  1 | john |       1 | laptop  |  12000 |  1
  2 | sara |       2 | phone   |    800 |  2
  3 | ali  |       3 | book    |     50 |  3
  1 | john |       1 | tablet  |    300 |  4
  3 | ali  |       3 | tv      |  30000 |  5
(5 rows)


postgres=# select * from users u
postgres-# full outer join orders o on u.id=o.user_id;
 id |  name  | user_id | product | amount | id
----+--------+---------+---------+--------+----
  1 | john   |       1 | laptop  |  12000 |  1
  2 | sara   |       2 | phone   |    800 |  2
  3 | ali    |       3 | book    |     50 |  3
  1 | john   |       1 | tablet  |    300 |  4
  3 | ali    |       3 | tv      |  30000 |  5
  5 | adwaid |         |         |        |
  6 | teena  |         |         |        |
  4 | rish   |         |         |        |
(8 rows)


postgres=# select * from users u
postgres-# left join orders o on u.id=o.user_id where o.user_id is null;
 id |  name  | user_id | product | amount | id
----+--------+---------+---------+--------+----
  5 | adwaid |         |         |        |
  6 | teena  |         |         |        |
  4 | rish   |         |         |        |
(3 rows)


postgres=# select u.name from users u
postgres-# left join orders o on u.id=o.user_id where o.user_id is null;
  name
--------
 adwaid
 teena
 rish
(3 rows)
