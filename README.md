# WeatherData

Simple demo app for pulling weather.gov public data.

## How to run

1) `mix deps.get`
2) `mix compile`
3) `mix run -e 'WeatherData.office("cle")`
4) `mix run -e 'WeatherData.alerts_active("AL")`


## Notes

Not intended for production use in it's current state.
It's only intended to serve as a learning exercise working 
with Elixir.

There are plenty of things I can do better like properly
adding guards and private functions to make the code a bit
cleaner but I wanted to get this demo out first.
