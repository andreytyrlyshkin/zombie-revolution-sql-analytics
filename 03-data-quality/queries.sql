-- Общее количество пропущенных значений по полю end_session:

select sum(case when end_session is null then 1.0 else 0.0 end) as cnt_all
    , sum(case when end_session is null then 1.0 else 0.0 end) / count(*) as part_blank
from skygame.game_sessions as sessions

--  Доля проблемных записей для каждого device_type:

select dev_type, sum(case when end_session is null then 1.0 else 0.0 end)/count(*) as cnt_blank
from skygame.game_sessions as sessions
    join skygame.users as users
        on sessions.id_user = users.id_user
group by dev_type

-- Процент проблемных записей для  iOS и для  Android:

select sum(case when dev_type = 'android' then 1.0 else 0.0 end)/count(*)*100 as android_cnt_blank
    , sum(case when dev_type = 'ios' then 1.0 else 0.0 end)/count(*)*100 as ios_cnt_blank
from skygame.game_sessions as sessions
    join skygame.users as users
        on sessions.id_user = users.id_user
where end_session is null