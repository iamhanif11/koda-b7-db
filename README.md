```
Table users{
  id integer [primary key]
  email varchar [unique, not null]
  fullname varchar [not null]
  password varchar [not null]
  pin integer [not null]
  picture varchar
  phone varchar [unique, not null]
  is_verified boolean
  created_at timestamp [default: `now()`]
  updated_at timestamp
}

Table wallet{
  id integer [primary key]
  user_id integer
  balance decimal
  created_at timestamp [default: `now()`]
  update_at timestamp
}

Table transactions{
  id integer [primary key]
  user_id integer
  receiver_id integer
  wallet_id integer
  payment_method_id integer
  order_amount integer [not null]
  notes varchar
  transaction_type varchar 
  status varchar
  service_fee integer [default: 2500]
  tax_amount integer
  sub_total integer
}

Table payment_method{
  id integer [primary key]
  name varchar [not null]
}

Ref: users.id - wallet.user_id
Ref: wallet.id < transactions.wallet_id
Ref: payment_method.id < transactions.payment_method_id
Ref: users.id < transactions.user_id
Ref: users.id < transactions.receiver_id

```

![ERD-weekly9](./weekly-9.png)