require "rails_helper"

# Twelve titles that sort alphabetically, so that with ten per page the
# first page is Alpha through Juliet and the second page is Kilo and Lima.
TWELVE_TITLES = ["Alpha", "Bravo", "Charlie", "Delta", "Echo", "Foxtrot", "Golf", "Hotel", "India", "Juliet", "Kilo", "Lima"]

def create_twelve_movies
  director = Director.new
  director.first_name = "Greta"
  director.last_name = "Gerwig"
  director.save

  TWELVE_TITLES.each do |title|
    movie = Movie.new
    movie.title = title
    movie.year = 2020
    movie.duration = 100
    movie.description = "A movie called #{title}."
    movie.image = "https://example.com/#{title.downcase}.jpg"
    movie.director_id = director.id
    movie.save
  end
end

describe "/movies" do
  it "shows only the first 10 movies on the first page", points: 5, hint: h("per_page page_param") do
    create_twelve_movies

    visit "/movies"

    expect(page).to have_text("Alpha"),
      "Expected page to have the title 'Alpha' (the first of 12 movies) on the first page, but didn't."

    expect(page).to have_text("Juliet"),
      "Expected page to have the title 'Juliet' (the 10th of 12 movies) on the first page, but didn't."

    expect(page).to_not have_text("Kilo"),
      "Expected page to NOT have the title 'Kilo' (the 11th of 12 movies) on the first page, but did."

    expect(page).to_not have_text("Lima"),
      "Expected page to NOT have the title 'Lima' (the 12th of 12 movies) on the first page, but did."
  end
end

describe "/movies?page=2" do
  it "shows the remaining movies on the second page", points: 5, hint: h("page_param") do
    create_twelve_movies

    visit "/movies?page=2"

    expect(page).to have_text("Kilo"),
      "Expected page 2 to have the title 'Kilo' (the 11th of 12 movies), but didn't."

    expect(page).to have_text("Lima"),
      "Expected page 2 to have the title 'Lima' (the 12th of 12 movies), but didn't."

    expect(page).to_not have_text("Alpha"),
      "Expected page 2 to NOT have the title 'Alpha' (the 1st of 12 movies), but did."
  end
end

describe "/movies" do
  it "has a link to the second page", points: 5, hint: h("series_nav") do
    create_twelve_movies

    visit "/movies"

    expect(page).to have_css("a[href*='page=2']"),
      "Expected page to have a link whose href includes 'page=2' (the pagination links), but didn't."
  end
end

describe "/directors" do
  it "shows 10 directors per page", points: 5, hint: h("page_param per_page") do
    TWELVE_TITLES.each_with_index do |last_name, index|
      director = Director.new
      director.first_name = "Director"
      director.last_name = last_name
      director.dob = (20 + index).years.ago
      director.save
    end

    visit "/directors"

    expect(page).to have_text("Alpha"),
      "Expected the first page of directors to have the last name 'Alpha' (the youngest of 12), but didn't."

    expect(page).to_not have_text("Kilo"),
      "Expected the first page of directors to NOT have the last name 'Kilo' (the 11th youngest of 12), but did."

    visit "/directors?page=2"

    expect(page).to have_text("Kilo"),
      "Expected page 2 of directors to have the last name 'Kilo' (the 11th youngest of 12), but didn't."
  end
end

describe "/actors" do
  it "shows 10 actors per page", points: 5, hint: h("page_param per_page") do
    TWELVE_TITLES.each_with_index do |last_name, index|
      actor = Actor.new
      actor.first_name = "Actor"
      actor.last_name = last_name
      actor.dob = (20 + index).years.ago
      actor.save
    end

    visit "/actors"

    expect(page).to have_text("Alpha"),
      "Expected the first page of actors to have the last name 'Alpha' (the youngest of 12), but didn't."

    expect(page).to_not have_text("Kilo"),
      "Expected the first page of actors to NOT have the last name 'Kilo' (the 11th youngest of 12), but did."

    visit "/actors?page=2"

    expect(page).to have_text("Kilo"),
      "Expected page 2 of actors to have the last name 'Kilo' (the 11th youngest of 12), but didn't."
  end
end

describe "/backdoor/movies" do
  before do
    allow_any_instance_of(ApplicationController).to receive(:authenticate_or_request_with_http_basic).and_return(true)
  end

  it "shows 10 movies per page", points: 5, hint: h("page_param per_page") do
    create_twelve_movies

    visit "/backdoor/movies"

    expect(page).to have_text("Alpha"),
      "Expected the first page of /backdoor/movies to have the title 'Alpha' (the first of 12), but didn't."

    expect(page).to_not have_text("Kilo"),
      "Expected the first page of /backdoor/movies to NOT have the title 'Kilo' (the 11th of 12), but did."

    visit "/backdoor/movies?page=2"

    expect(page).to have_text("Kilo"),
      "Expected page 2 of /backdoor/movies to have the title 'Kilo' (the 11th of 12), but didn't."
  end
end
