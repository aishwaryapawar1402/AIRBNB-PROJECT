{{
  config(
    materialized = 'ephemeral'
    )
}}

with hosts as
(
    select
       HOST_ID,
       HOST_NAME,
       HOST_SINCE,
       IS_SUPERHOST,
      HOST_CREATED_AT
   from
      {{ref('obt')}}
)
select * from hosts