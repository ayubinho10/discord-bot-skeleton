
require "discordrb"
require "net/http"
require "json"

token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])

bot.message(content: "!vad är jag") do |event|
  event.respond("Du är bäst #{event.user.name}!")
end

bot.message(start_with: "!hund") do |event|

  ras = event.content.split(" ")[1]

  if ras == nil
    adress = "https://dog.ceo/api/breeds/image/random"
  else
    adress = "https://dog.ceo/api/breed/#{ras}/images/random"
  end

  begin
    body = Net::HTTP.get(URI(adress))
    data = JSON.parse(body)

    if data["status"] == "error"
      event.respond("Jag känner inte till den hundrasen. Skriv rasens engelska namn!")
    else
      event.respond(data["message"])
    end

  rescue SocketError
    event.respond("Jag kan inte nå hundtjänsten just nu. Försök igen senare.")
  end

end

bot.run
