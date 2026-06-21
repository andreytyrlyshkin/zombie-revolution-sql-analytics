-- расчёт средней длительности игровых сессий по когортам:

select case when date_trunc('month', reg_date) between '2022-11-01'::date and 	'2022-12-31'::date 
		then '11-12.2022' 
		else 'other' end as cohort
    , avg(sessions.end_session - sessions.start_session) as avg_session
from skygame.users as users
    left join skygame.game_sessions as sessions
        on sessions.id_user = users.id_user
where sessions.end_session is not null
    and sessions.end_session - sessions.start_session > interval '5 minute'
group by cohort;

-- Расчет K-factor:

with invitations_table as
    (select users.*
        , coalesce(ref_reg, 0) as ref_reg
    from skygame.users as users
        left join skygame.referral as referrals
            on users.id_user = referrals.id_user)
            
, general_data as
    (select count(distinct id_user) as cnt_unique_users
        , sum(ref_reg) as success_reg
    from invitations_table)
    
, k_factor as
    (select success_reg::float/cnt_unique_users as k_factor
    from general_data)

, avg_cohort as
    (select count(*)/count(distinct date_trunc('month', reg_date)) as volume
    from skygame.users)
    
select k_factor * volume
    from k_factor
        cross join avg_cohort