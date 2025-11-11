require 'json'
require 'open-uri'

ALPHABET = ("A".."Z").to_a # Create an array of English alphabet chars.
API_URL_BASE = "https://dictionary.lewagon.com/"

class GamesController < ApplicationController
  def new
    @letters = []
    10.times { @letters << ALPHABET.sample }
  end

  def score
    @word = params[:word].upcase
    @letters = params[:letters].chars.to_a

    # Check for word found in letters array
    in_array = in_array?(@word, @letters)

    # Check for valid word in API
    is_word = validate_word(@word)

    @true_false ="is_word: #{is_word}, in_array: #{in_array}"

    session[:score] ? @score = session[:score] : @score = 0

    if in_array && is_word
      # Since this is a "win" condition, compute the score and save in session
      @score += compute_score(@word)
      session[:score] = @score
 
      @user_string = <<-HTML
        <p class="fs-3"><strong>Congratulations!</strong> #{@word} is a valid English word!</p>
        HTML
    elsif (in_array == true) && (is_word == false)
      @user_string = <<-HTML
        <p class="fs-3">Sorry but <strong>#{@word}</strong> does not seem to be a valid English word...</p>
      HTML
    else
      @user_string = <<-HTML
        <p class="fs-3">Sorry but <strong>#{@word}</strong> can't be built out of #{@letters.join(',')}</p>
      HTML
    end

    @score_string = <<-HTML
      <p class="fs-3"><strong>Your score:</strong> #{@score}</p>
    HTML

  end

  def compute_score(word)
    # Returns a word score based on character count
    return word.length * 50
  end

  # Returns a true/false response after checking the word dicitonary via API
  def validate_word(word)

    @url = "#{API_URL_BASE}#{word}"
    results = URI.parse(@url).read
    data = JSON.parse(results)
    return data["found"]
  end

  def in_array?(word, letters_array)
    # Matches characters in word to available characters in letter array
    # If all are contained (uniquely) in array, returns true. Else, false.
    # Do so by counting the letters in WORD - these must all be equal or less than
    # the couont of the same letter in the letters array
    word.chars.all? { |letter| word.count(letter) <= letters_array.count(letter) }
  end
end

