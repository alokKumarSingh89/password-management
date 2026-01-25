class EntriesController < ApplicationController
    before_action :authenticate_user!
    
    def index
        @entries = current_user.entries.all
        @main_entry = current_user.entries.first
    end

    def create
        @entry = current_user.entries.new(entry_params)
        if @entry.save
            redirect_to root_path, notice: "Entry created successfully."
        else
            flash[:alert] = "Error creating entry."
            render :new, status: :unprocessable_entity
        end
    end

    def show
        @entry = current_user.entries.find(params[:id])
    end

    def new
        @entry = Entry.new
    end

    private
    def entry_params
        # params.require(:entry).permit(:title, :content)
        params.expect(entry: [:name, :username, :password, :url])
    end
end