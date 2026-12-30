from textblob import TextBlob

def get_sentiment(text):
    return TextBlob(text).sentiment.polarity


def model(dbt, session):
    dbt.config(
        materialized = "table",
        packages=["textblob", "snowflake-connector-python[pandas]"]
    )

    sentiment_df = dbt.ref("fct_reviews")

    df = sentiment_df.to_pandas()

    df["SENTIMENT_SCORE"] = df["REVIEW_TEXT"].apply(get_sentiment)

    # return final dataset (Pandas DataFrame)
    return df