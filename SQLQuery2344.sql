create database Sport_Analysis;

select * 
from dbo.Payments;

select COUNT(*) as total_Rows
from dbo.Payments;
	
select 
    SUM(amount_usd) as Total_Amount 
from dbo.Payments

select 
    AVG(amount_usd) as Avg_Amount
from dbo.Payments

select *
from dbo.Payments 
where tournament_id is null
      or amount_usd is null
       or currency is null
       or completed_at is null ;

SELECT 
     TABLE_NAME,
     COLUMN_NAME,
     DATA_TYPE,
     IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME,ORDINAL_POSITION ;



select Table_Name
from INFORMATION_SCHEMA.TABLES
where TABLE_TYPE = 'BASE TABLE'
order by TABLE_NAME ;

select
    Table_Name,
    Column_Name,
    Constraint_Name
from INFORMATION_SCHEMA.KEY_COLUMN_USAGE
where OBJECTPROPERTY (
      OBJECT_ID(CONSTRAINT_NAME ), 'IS PRIMARY KEY ' ) = 1 
order by TABLE_NAME;


select 'Users' as TableName, COUNT(*) as TotalRecords 
from dbo.Users
UNION ALL
select 'Games' ,COUNT (*) from dbo.Games
union all
select ' Match' ,COUNT(*) from dbo.Match
union all
select 'Tournments' ,COUNT(*) from dbo.Tournments
union all
select ' Teams ' , COUNT(*) from dbo.Teams
union all
select ' Leaderboards' ,COUNT(*) from dbo.Leaderboards
union all 
select ' Payments' , COUNT(*) from dbo.Payments
union all
select ' Subscriptions', COUNT(*) from dbo.Subscriptions;


select USER_ID,COUNT(*) as
DuplicateCount
from dbo.Users
group by user_id
having COUNT(*) > 1;

select payment_id, COUNT(*) as 
Duplicatecount
from dbo.Payments
group by payment_id
having COUNT(*) > 1;

select team_id, COUNT(*) as 
DuplicateCount
from dbo.Teams
group by team_id
having COUNT(1) > 1;

select game_id , COUNT(*) as
DuplicateCount
from dbo.Games
group by game_id
having COUNT(*) > 1;

select *
from dbo.Payments
where tournament_id is not null
   and amount_usd is not null
   and currency is not null
    and completed_at is not null ;

select 
    SUM(case when user_id is null then 1 else 0 end)
  as nulluserIDs,
     SUM(case when username  is null then 1 else 0 end )
         as nullusername,
     SUM(case when created_at is null then 1 else 0 end )
          as nullcreatedat,
    SUM(case when email is null then 1 else 0 end)
          as nullemail
from dbo.Users;

select 
    SUM(case when team_id is null then 1 else 0 end)
        as nullteamID,
    SUM(case when game_id is null then 1 else 0 end )
        as nullgameID,
    SUM(case when team_name is null then 1 else 0 end )
        as nullteamname 
from dbo.Teams;

select 
    SUM(case when tournament_id is null then 1 else 0 end )
        as nulltournamentID,
    SUM(case when amount_usd is null then 1 else 0 end ) 
        as nullAmountUsd,
    SUM(case when currency is null then 1 else 0 end )
        as nullCurrency,
    SUM(case when completed_at is null then 1 else 0 end )
        as nullCompletedAt
from dbo.Payments;



select 
    SUM(case when tournament_id is null then 1 else 0 end)
       as NullTournamentID,
    SUM(case when organizer_id is null then 1 else 0 end )
       as NullOrganizerID,
    SUM(case when game_id is null then 1 else 0 end )
       as NullGameID,
    SUM(case when prize_pool_usd is null then 1 else 0 end )
      as NullPrizePool
from dbo.Tournments;

select s.*
from dbo.Subscriptions s 
left join dbo.Users u
    on s.user_id = u.user_id
where u.user_id is null;
    
select *
from dbo.Payments
where amount_usd < 0 ;

select *
from dbo.Match
where score_team_a < 0 
    or score_team_b < 0 ;

select *
from dbo.Tournments
where registration_end < registration_start
   or tournament_end < tournament_start 

select g.*
from dbo.Games g
left join Match m
  on g.game_id = m.game_id
where m.game_id is null ;

select *
from dbo.Subscriptions
where price_usd < 0 ;

select 
   COUNT(*) as Totalusers,
   SUM(case when status = 'active' then 1 else 0 end )
     as ActiveUsers,
   SUM(case when status = 'inactive' then 1 else 0 end ) 
   as inactiveUsers 
from dbo.Users;

select 
    country_code,
    COUNT(*) as Totalusers 
from dbo.Users
group by country_code
order by Totalusers desc ;

SELECT
    YEAR(created_at) AS RegistrationYear,
    MONTH(created_at) AS RegistrationMonth,
    COUNT(*) AS NewUsers
FROM dbo.Users
WHERE created_at IS NOT NULL
GROUP BY YEAR(created_at), MONTH(created_at)
ORDER BY RegistrationYear, RegistrationMonth


select 
    genre,
    COUNT(*) as TotalGames
from dbo.Games
group by genre
order by TotalGames ;

select * 
from dbo.Games
where is_active = 1;

select 
   team_name,
   total_wins,
   total_losses,
   team_rating,
 cast ( 100.0 * total_wins / nullif(total_wins + total_losses ,0 )
     as decimal ( 6,2 )
    ) as winratepercentage
from dbo.Teams
order by winratepercentage desc ;


select 
   status,
   COUNT(*)  as Total_Tournments,
   SUM(prize_pool_usd) as total_Prize,
   AVG(prize_pool_usd) as Average_Prize
from dbo.Tournments
group by status
order by Total_Tournments desc ;

select
g.title as gametitle,
COUNT (t.team_id) as Totalgames,
AVG(cast(t.team_rating as float )) as AverageTeamRating,
SUM(t.total_wins) as totalwins
from dbo.Games g
left join dbo.Teams t 
    on g.game_id = t.game_id
group by g.title
order by Totalgames desc ;

select
   status,
   COUNT(*) as totaltournments,
   SUM(prize_pool_usd) as totalpoolprize,
   avg(prize_pool_usd) as Averagepoolprize
from dbo.Tournments
group by status
order by totaltournments desc;

select * 
from [dbo].[Tournment  regestration]

select
    t.title as Tournmentname,
    COUNT(tr.registration.id) as TotalRegistrations 
from dbo.Tournments t
left join [dbo].[Tournment  regestration]
     on t.tournament_id = tr.tournament_id 
group by title
order by TotalRegistrations desc ;

select 
  status ,
  COUNT(*) as TotalMatches,
  AVG(cast(match_duration_min as float)) as AverageDurationMins,
  AVG(cast(average_latency_ms as float)) as AverageLatencyMS
from dbo.Match
group by status
order by TotalMatches desc ;

SELECT
    YEAR(scheduled_at) AS MatchYear,
    MONTH(scheduled_at) AS MatchMonth,
    COUNT(*) AS TotalMatches
FROM dbo.Match
WHERE scheduled_at IS NOT NULL
GROUP BY YEAR(scheduled_at), MONTH(scheduled_at)
ORDER BY MatchYear, MatchMonth;



SELECT
    COUNT(*) AS TotalPayments,
    SUM(CASE WHEN status = 'completed'
        THEN amount_usd ELSE 0 END) AS TotalRevenue,
    SUM(CASE WHEN status = 'pending'
        THEN amount_usd ELSE 0 END) AS PendingAmount,
    SUM(CASE WHEN status = 'failed'
        THEN amount_usd ELSE 0 END) AS FailedAmount
FROM dbo.Payments 

select 
    type as paymentType,
    COUNT(*) as TotalTransactions,
    SUM(amount_usd) as TotalAmount,
    AVG(amount_usd) as Averagepayment
from dbo.Payments
where status = 'completed'
group by type
order by TotalAmount  ;


select 
    billing_cycle,
    status,
    COUNT(*) as TotalSubricptions,
    SUM(price_usd) as TotalSubscriptionvalue,
    AVG(price_usd) as AverageSubscription
from dbo.Subscriptions
group by billing_cycle,status
order by TotalSubricptions ;

select
   u.username,
   s.billing_cycle,
   s.price_usd,
   s.start_date,
   s.end_date,
   s.auto_renew
from dbo.Users u
  left join dbo.Subscriptions s
      on u.user_id = s.user_id
where s.status = 'active' ;

select 
   l.player_id,
   g.title as Gametitle,
   l.rank_position,
   l.total_matches,
   l.wins,
   l.losses,
   l.win_rate
from dbo.Leaderboards l
 left join dbo.Games g
      on l.game_id = g.game_id
order by rank_position asc ;

create or alter view dbo.vw_usersperformance 
as
select 
    u.user_id,
    u.username,
    u.country_code,
    u.status as userstatus,
    u.account_tier,
    p.preferred_game,
    p.skill_rating,
    p.rank_tier,
    p.total_matches,
    p.wins,
    p.losses,
    p.win_rate,
    p.total_prize_earned
from dbo.Users u
left join dbo.Leaderboards p 
  on u.user_id = p.game_id
go ;
  

create or alter view dbo.vw_Tournamentmatch
as 
select
    m.match_id,
    t.title as Tournamenttitle,
    g.title as gametitle,
    m.team_a_id as Team A,
    m.team_b _id as Team B,
    m.winner_id as WinnerTeam
    m.status as Matchstatus,
    m.scheduled_at,
    m.match_duration_min,
    m.average_latency_ms
from dbo.



CREATE OR ALTER VIEW dbo.vw_TournamentMatchAnalysis
AS
SELECT
    m.match_id,
    t.title AS TournamentName,
    g.title AS GameTitle,
    m.team_a_id AS TeamA,
    m.team_b_id AS TeamB,
    m.winner_id AS Winner,
    m.score_team_a,
    m.score_team_b,
    m.status AS MatchStatus,
    m.scheduled_at,
    m.match_duration_min,
    m.average_latency_ms
FROM dbo.Match m
 left join dbo.Tournments t 
    on m.tournament_id = t.tournament_id 
left join dbo.Games g
    on g.game_id = m.game_id;
 go

 select *
 from dbo.vw_TournamentMatchAnalysis;

CREATE OR ALTER VIEW dbo.vw_PaymentAnalysis
AS
SELECT
    p.payment_id,
    u.username,
    p.tournament_id,
    p.type AS PaymentType,
    p.amount_usd,
    p.currency,
    p.payment_method,
    p.status AS PaymentStatus,
    p.created_at,
    p.completed_at
FROM dbo.Payments p
left join dbo.Users u
  on p.user_id = u.user_id;
go

select * 
from dbo.vw_PaymentAnalysis;

CREATE OR ALTER VIEW dbo.vw_SubscriptionAnalysis
AS
SELECT
    s.subscription_id,
    u.username,
    s.billing_cycle,
    s.price_usd,
    s.start_date,
    s.end_date,
    s.auto_renew,
    s.status AS SubscriptionStatus,
    s.next_billing_date
from dbo.Subscriptions s
left join dbo.Users u 
   on u.user_id = s.user_id ;
go


select * 
from dbo.vw_SubscriptionAnalysis ;