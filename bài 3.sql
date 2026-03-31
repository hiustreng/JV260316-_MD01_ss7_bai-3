create table post(
    post_id serial primary key ,
    user_id int not null ,
    content text,
    tags text[],
    created_at timestamp default current_timestamp,
    is_public boolean default true
);
create table post_like(
    user_id int not null ,
    post_id int not null ,
    liked_at timestamp default  current_timestamp,
    primary key (user_id, post_id)
);
--1.
explain analyze select *
from post
where is_public = true and content ilike '%du lịch%';
create index idx_post_content_lower on  post(lower(content));
--2.a
create index idx_post_tags_gin on post using gin(tags);
--2.b
explain analyze select *
from post
where tags @> array ['travel'];
--3.a
create index idx_post_recent_public
on post(created_at desc )
where is_public=true;
--3.b
explain analyze select *
                from post
                where is_public = true and created_at >= now()- interval '7 days';
--4.a
create index idx_user_created_post
on post (user_id,created_at desc );
--4.b
explain analyze select *
from post
where user_id in (1,2,3)
order by created_at desc ;