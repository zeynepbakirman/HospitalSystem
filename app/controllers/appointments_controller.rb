class AppointmentsController < ApplicationController
  before_action :set_appointment, only: %i[ show update destroy ]

  # GET /appointments
  #
  # Doktor + Hasta bilgileriyle birlikte JSON döner.
  def index
    @appointments = Appointment.includes(:doctor, :patient).order(created_at: :desc)

    render json: @appointments.as_json(
      include: {
        doctor:  { only: [:id, :name, :branch] },
        patient: { only: [:id, :name] }
      }
    )
  end

  # GET /appointments/1
  def show
    render json: @appointment
  end

  # POST /appointments
  #
  # Beklenen body:
  # {
  #   "appointment": {
  #     "doctor_id": 1,
  #     "patient_id": 2,
  #     "appointment_date": "2025-12-01T09:00:00.000Z"
  #   }
  # }
  def create
  @appointment = Appointment.new(appointment_params)

  if @appointment.save
    render json: @appointment, status: :created, location: @appointment
  else
    render json: @appointment.errors, status: :unprocessable_content
  end
end


  # PATCH/PUT /appointments/1
  def update
    if @appointment.update(appointment_params)
      render json: @appointment
    else
      render json: @appointment.errors, status: :unprocessable_entity
    end
  end

  # DELETE /appointments/1
  def destroy
    @appointment.destroy!
    head :no_content
  end

  private

    def set_appointment
      @appointment = Appointment.find(params[:id])
    end

    def appointment_params
      params
        .require(:appointment)
        .permit(:doctor_id, :patient_id, :appointment_date)
    end
end
