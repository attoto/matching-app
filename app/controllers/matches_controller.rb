class MatchesController < ApplicationController
  before_action :authenticate_user!

  def index
    @matches = Match
      .where(user: current_user)
      .or(Match.where(matched_user: current_user))
  end
end
