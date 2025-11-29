#!/bin/bash

TOKEN="e9e1c526dc6080eb3024712e210a10a490262fda"
STOCKS=("AAPL" "MSFT" "GOOGL")

for stock in "${STOCKS[@]}"
do
    curl -H "Content-Type: application/json" \
         -H "Authorization: Token $TOKEN" \
         "https://api.tiingo.com/tiingo/daily/$stock/prices?startDate=2019-01-02&endDate=2020-01-01"
done

