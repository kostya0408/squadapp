class RequestController < ApplicationController
    def index
        @requests = Request.all
    end
end
