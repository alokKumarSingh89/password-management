class EntriesController < ApplicationController
    before_action :authenticate_user!
    
    before_action :set_entry, only: [:show, :destroy, :edit, :update]

    def index
        @entries = current_user.entries.order(:name => :desc)
        @main_entry = @entries.first
    end

    def create
        @entry = current_user.entries.new(entry_params)
        
        if @entry.save
            flash.now[:notice] = "<strong>#{@entry.name}</strong> created successfully.".html_safe
            respond_to do |format|
                format.html { redirect_to root_path }
                format.turbo_stream {}
            end
        else
            render :new, status: :unprocessable_entity
        end
    end

    def show
    end

    def new
        @entry = Entry.new
    end

    def edit
    end

    def update
        if @entry.update(entry_params)
            flash.now[:notice] = "<strong>#{@entry.name}</strong> updated successfully.".html_safe
            respond_to do |format|
                format.html { redirect_to @entry }
                format.turbo_stream {}
            end
        else
            render :edit, status: :unprocessable_entity
        end
    end         

    def destroy
        @entry.destroy
        flash.now[:notice] = "<strong>#{@entry.name}</strong> deleted successfully.".html_safe
        respond_to do |format|
            format.html { redirect_to root_path }
            format.turbo_stream {}
        end
    end

    private
    def entry_params
        # params.require(:entry).permit(:title, :content)
        params.expect(entry: [:name, :username, :password, :url])
    end

    def set_entry
        @entry = current_user.entries.find(params[:id])
    end
end