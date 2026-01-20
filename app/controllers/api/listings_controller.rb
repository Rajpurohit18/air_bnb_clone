class Api::ListingsController < ApplicationController
  def index    
    @listings = if valid_bounds?
      Listing.in_bounds(bounds).includes(:reviews)
    else
      Listing.all.includes(:reviews)
    end
    
    if @listings
      render :index  
    else
      render json: ["Listings not found!"], status: 422
    end
  end

  def show
    @listing = Listing.includes(:reviews).includes(:reviewers).find_by(id: params[:id])

    if @listing
      render :show
    else
      render json: ["Listing not found!"], status: 422
    end
  end
  
  private

  def listing_params
    params.require(:listing).permit(:title, :description, :num_guests, :listing_type, :num_beds, :num_baths, :price, :self_check_in, :parking, :kitchen, :washer, :dryer, :dishwasher, :wifi, :tv, :bathroom_essentials, :bedroom_comforts, :coffee_maker, :hair_dryer, :location, :location_description, :lat, :long, :host_id, photos: [], thumbnails: [])
  end

  def bounds
    params[:bounds]
  end

  def valid_bounds?
    return false if bounds.blank? || bounds == "undefined" || bounds == "null" || bounds == "{}"
    begin
      parsed = JSON.parse(bounds)
      parsed.is_a?(Hash) && parsed["northEast"].present? && parsed["southWest"].present?
    rescue JSON::ParserError
      false
    end
  end

  def user_id
    params[:user_id]
  end
end
