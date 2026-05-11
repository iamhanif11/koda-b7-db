```
Table users{
  id integer [primary key]
  email varchar [unique, not null]
  fullname varchar 
  password varchar [not null]
  pin char(6) 
  picture varchar
  phone varchar [unique]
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
  amount integer [not null]
  transaction_type varchar 
  status varchar
  created_at timestamp [default: `now()`]
  update_at timestamp
}

Table transfer_detail{
  id integer [primary key]
  transaction_id integer
  receiver_id integer
  notes varchar
  created_at timestamp
}

Table topup_detail{
  id integer [primary key]
  transaction_id integer
  payment_method_id integer
  service_fee integer
  tax_amount integer
  sub_total integer
}

Table payment_method{
  id integer [primary key]
  name varchar
}

Ref: users.id - wallet.user_id
Ref: users.id < transactions.user_id
Ref: users.id < transfer_detail.receiver_id
Ref: transactions.id < topup_detail.transaction_id
Ref: payment_method.id < topup_detail.payment_method_id
Ref: transactions.id < transfer_detail.transaction_id


```

![ERD-weekly9](./weekly-9.png)