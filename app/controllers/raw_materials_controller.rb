class RawMaterialsController < ApplicationController
  def index
    @raw_materials = RawMaterial.all
  end

  def new
    @raw_material = RawMaterial.new
  end

  def create
    @raw_material = RawMaterial.new(rawmaterial_params)
    if @raw_material.save
      redirect_to raw_materials_path, notice: 'Raw material was successfully created.'
      else
        render :new, status: :unprocessable_entity
      end
  end
  def edit
    @raw_material = RawMaterial.find(params[:id])
  end
  def update
    @raw_material = RawMaterial.find(params[:id])
    if @raw_material.update(rawmaterial_params)
      redirect_to raw_materials_path, notice: 'Raw material was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def delete
    @raw_material = RawMaterial.find(params[:id])
    @raw_material.destroy
    redirect_to raw_materials_path,notice: "deleted"
  end
  private
  def rawmaterial_params
    params.require(:raw_material).permit(:name, :company, :quantity , :cost_per_unit)
  end
end
