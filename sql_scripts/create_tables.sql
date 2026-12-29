create table users(
id serial PRIMARY key,
name varchar(50),
mobile varchar(10),
email text check(email like '%@%'),
password varchar(255),
status varchar(20) check(status in ('Active', 'Inactive')),
created_date date,
updated_date date
);

create table history(
h_id serial primary key,
question text,
llm_response text,
created_date date,
updated_date date,
status varchar(20) check(status in ('Active', 'Inactive')),
user_id bigint,
foreign key(user_id)
references users(id)
)