select users.id_user, reg_date, sum(extract(epoch from (end_session - 	start_session))::float/ 60)  as session_minutes
from skygame.game_sessions as sessions
    join skygame.users as users
        on sessions.id_user = users.id_user
where start_session is not null
    and end_session is not null
    and date_part('year', reg_date) = 2022
group by users.id_user, reg_date
order by session_minutes desc
limit 25