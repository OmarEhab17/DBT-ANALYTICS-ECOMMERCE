-- back compat for old kwarg name
  
  begin;
    
        
            
            
            
            
        
    

    

    merge into ANALYTICS_DB.DBT_DEV_marts.fct_payments as DBT_INTERNAL_DEST
        using ANALYTICS_DB.DBT_DEV_marts.fct_payments__dbt_tmp as DBT_INTERNAL_SOURCE
        on ((DBT_INTERNAL_SOURCE.order_id = DBT_INTERNAL_DEST.order_id))

    
    when matched then update set
        "ORDER_ID" = DBT_INTERNAL_SOURCE."ORDER_ID","CUSTOMER_ID" = DBT_INTERNAL_SOURCE."CUSTOMER_ID","PAYMENT_METHOD" = DBT_INTERNAL_SOURCE."PAYMENT_METHOD","PAYMENT_AMOUNT" = DBT_INTERNAL_SOURCE."PAYMENT_AMOUNT","PAYMENT_DATE" = DBT_INTERNAL_SOURCE."PAYMENT_DATE","PAYMENT_STATUS" = DBT_INTERNAL_SOURCE."PAYMENT_STATUS"
    

    when not matched then insert
        ("ORDER_ID", "CUSTOMER_ID", "PAYMENT_METHOD", "PAYMENT_AMOUNT", "PAYMENT_DATE", "PAYMENT_STATUS")
    values
        ("ORDER_ID", "CUSTOMER_ID", "PAYMENT_METHOD", "PAYMENT_AMOUNT", "PAYMENT_DATE", "PAYMENT_STATUS")

;
    commit;