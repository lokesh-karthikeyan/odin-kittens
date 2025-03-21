class KittensController < ApplicationController
  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html
      format.json { render json: @kittens }
    end
  end

  def show
    @kitten = Kitten.find(params[:id])

    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end

  def new = (@kitten = Kitten.new)

  def edit = (@kitten = Kitten.find(params[:id]))

  def create
    @kitten = Kitten.new(kitten_params)

    if @kitten.save
      redirect_to @kitten, notice: "Kitten was successfully created!"
    else
      render :new, status: :unprocessable_entity
      flash.now[:alert] = "Unable to create your Kitten. Try again!"
    end
  end

  def update
    @kitten = Kitten.find(params[:id])

    if @kitten.update(kitten_params)
      redirect_to @kitten, notice: "Kitten was successfully updated!"
    else
      render :new, status: :unprocessable_entity
      flash.now[:alert] = "Unable to update your Kitten. Try again!"
    end
  end

  def destroy
    @kitten = Kitten.find(params[:id])

    @kitten.destroy
    redirect_to kittens_url, notice: "Kitten was successfully deleted!"
  end

  private

  def kitten_params = params.expect(kitten: [ :name, :age, :cuteness, :softness ])
end
