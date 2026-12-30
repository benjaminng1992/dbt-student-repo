select a.listing_id,
    a.review_date,
    d.created_at from {{ ref('fct_reviews') }} a left join {{ ref('dim_listing_cleansed') }} d 
on a.listing_id = d.listing_id where a.review_date < d.created_at
limit 10