class PatientsController < ApplicationController
  before_action :set_patient, only: %i[ show update destroy ]

  # GET /patients
  def index
    @patients = Patient.all
    render json: @patients
  end

  # GET /patients/1
  def show
    render json: @patient
  end

  # POST /patients
  #
  # Frontend şöyle gönderiyor:
  # { "name": "Nurettin Şenyer" }
  #
  # Biz de adı alıp var olan hastayı buluyor
  # yoksa oluşturuyoruz.
  def create
    name = params[:name] || params.dig(:patient, :name)

    if name.blank?
      render json: { error: "name parametresi gerekli" }, status: :unprocessable_entity
      return
    end

    @patient = Patient.find_or_create_by(name: name)

    render json: @patient, status: :created
  end

  # PATCH/PUT /patients/1
  def update
    if @patient.update(patient_params)
      render json: @patient
    else
      render json: @patient.errors, status: :unprocessable_entity
    end
  end

  # DELETE /patients/1
  def destroy
    @patient.destroy!
    head :no_content
  end

  private

    # Use callbacks to share common setup or constraints between actions.
    def set_patient
      @patient = Patient.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def patient_params
      params.require(:patient).permit(:name)
    end
end
