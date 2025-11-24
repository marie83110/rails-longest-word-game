class GamesController < ApplicationController
  require "open-uri"
  require "json"

  def new
    @letters = Array.new(10) { ('A'..'Z').to_a.sample }
  end

  def score
    @letters = params[:letters].split
    @word = params[:word]

    if !in_grid?(@word, @letters)
      @message = "Sorry, #{@word} can't be built out of #{@letters.join(', ')}."
    elsif !english_word?(@word)
      @message = "Sorry, #{@word} is not a valid English word."
    else
      @message = "Congratulations! #{@word} is a valid English word!"
    end
  end

  private

  def in_grid?(word, letters)
    word.upcase.chars.all? { |char| word.upcase.count(char) <= letters.count(char) }
  end

  def english_word?(word)
    url = "https://dictionary.lewagon.com/#{word.downcase}"
    response = URI.open(url).read
    JSON.parse(response)["found"]
  end
end
