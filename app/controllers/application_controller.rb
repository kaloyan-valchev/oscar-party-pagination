class ApplicationController < ActionController::Base
  include Pagy::Method
  
  skip_forgery_protection
end
