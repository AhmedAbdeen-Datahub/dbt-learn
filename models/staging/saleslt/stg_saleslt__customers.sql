with source as (
    select * from {{ source('saleslt', 'Customer') }}
),

renamed as (
    select
        CustomerID      as customer_id,
        Title           as title,
        FirstName       as first_name,
        MiddleName      as middle_name,
        LastName        as last_name,
        CompanyName     as company_name,
        SalesPerson     as sales_person,
        EmailAddress    as email_address,
        Phone           as phone,
        ModifiedDate    as modified_at
    from source
)

select * from renamed       
