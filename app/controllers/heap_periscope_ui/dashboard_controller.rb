# frozen_string_literal: true

module HeapPeriscopeUi
  class DashboardController < ApplicationController
    def index
      # @reports = ProfilerReport.order(reported_at: :desc)
      #                          .page(params[:page])
      #                          .per(HeapPeriscopeUi.default_items_per_page || 25)
    end
  end
end