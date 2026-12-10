class MoviesController < ApplicationController
  def index
    matching_movies = Movie.all

    ordered_movies = matching_movies.order({ :year => :desc, :title => :asc })

    @pagy, @list_of_movies = pagy(ordered_movies)
    
    render({ :template => "movie_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_movies = Movie.where({ :id => the_id })

    @the_movie = matching_movies.at(0)

    render({ :template => "movie_templates/show" })
  end
end
