with base as (
    select
        coalesce(s."Reference_ID", 'N/A') as reference_id,
        coalesce(s."Product_Name", 'N/A') as product_name,
        coalesce(s."Sales_Agent_Name", 'N/A') as sales_agents,
        coalesce(s."Country", 'N/A') as country,
        coalesce(s."Campaign_Name", 'N/A') as campaign,
        coalesce(s."Source", 'N/A') as source,
        coalesce(s."Total_Amount", 0) + coalesce(s."Total_Rebill_Amount", 0) - coalesce(s."Returned_Amount", 0) as revenue_with_rebills,
        coalesce(s."Total_Rebill_Amount", 0) as revenue_from_rebills,
        coalesce(s."Number_Of_Rebills", 0) as number_of_rebills,
        coalesce(s."Discount_Amount", 0) as discount_amount,
        coalesce(s."Returned_Amount", 0) as returned_amount,
        s."Return_Date_Kyiv" as return_date_kyiv,
        s."Return_Date_Kyiv" at time zone 'Europe/Kiev' at time zone 'UTC' as return_date_utc,
        s."Return_Date_Kyiv" at time zone 'Europe/Kiev' at time zone 'America/New_York' as return_date_ny,
        s."Order_Date_Kyiv" as order_date_kyiv,
        s."Order_Date_Kyiv" at time zone 'Europe/Kiev' at time zone 'UTC' as order_date_utc,
        s."Order_Date_Kyiv" at time zone 'Europe/Kiev' at time zone 'America/New_York' as order_date_ny,
        case 
            when s."Return_Date_Kyiv" is not null and s."Order_Date_Kyiv" is not null 
            then (s."Return_Date_Kyiv"::date - s."Order_Date_Kyiv"::date)
            else null
        end as days_to_return
    from {{ ref('sales_data') }} s
)

select * from base
