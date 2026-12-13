defmodule WeatherData do
  @moduledoc """
  Documentation for `WeatherData`.
  """

  @doc """
  Fetches a GET request for `office_id`
  Extracts the response body from JSON to a map
  Restructures the response payload and back to JSON

  ## Examples

      iex> WeatherData.office("cle")
      {"email":"nwscle@noaa.gov","id":"CLE","name":"Cleveland, OH","phone":null}

  """
  def office(office_id) do
    office_id = String.upcase(office_id)

    weather_req = Req.new(
      base_url: "https://api.weather.gov",
      headers: [user_agent: "gatewaybit-app"]
    )

    {:ok, response} = Req.get(weather_req, url: "/offices/:office_id",
    path_params: [office_id: office_id])

    {:ok, data} = JSON.decode(response.body)

    id = data["id"]
    name = data["name"]
    phone = data["phone"]
    email = data["email"]

    out = %{
      "id" => id,
      "name" => name,
      "phone" => phone,
      "email" => email
    }

    JSON.encode!(out) |> IO.puts()

  end
end
