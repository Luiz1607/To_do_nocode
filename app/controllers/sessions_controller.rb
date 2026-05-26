class SessionsController < ApplicationController
  def new
    redirect_to tasks_path if logged_in?
  end

  def create
    user = User.find_by(email: params.dig(:session, :email).to_s.strip.downcase)

    if user&.authenticate(params.dig(:session, :password))
      session[:user_id] = user.id
      flash[:notice] = "Login realizado com sucesso."
      redirect_to tasks_path
    else
      flash.now[:alert] = "E-mail ou senha inválidos."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    flash[:notice] = "Você saiu da aplicação."
    redirect_to new_session_path
  end
end
