require "open-uri"
require "json"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ('A'..'Z').to_a.sample }
  end

  def score
    @word    = params[:word].to_s.upcase
    @letters = params[:letters].to_s.split(" ")

    if !word_in_grid?(@word, @letters)
      @result = "The word can’t be built out of the original grid ❌"
    elsif !english_word?(@word)
      @result = "The word is valid according to the grid, but is not a valid English word ❌"
    else
      @result = "The word is valid according to the grid and is an English word ✅"
    end
  end

  private

  def word_in_grid?(word, letters)
    word.chars.all? { |letter| word.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    url = "https://wagon-dictionary.herokuapp.com/#{word.downcase.strip}"
    response = URI.open(url).read
    json = JSON.parse(response)
    json["found"]
  rescue
    true
  end
end
