class TasksController < ApplicationController
  before_action :require_login
  before_action :set_task, only: %i[show edit update destroy toggle_status]

  def index
    @filter = params[:filter].presence_in(%w[pending completed]) || "all"
    @tasks = filtered_tasks.ordered
  end

  def show
  end

  def new
    @task = current_user.tasks.new(status: :pending, priority: :medium)
  end

  def create
    @task = current_user.tasks.new(task_params)

    if @task.save
      flash[:notice] = "Tarefa criada com sucesso."
      redirect_to tasks_path
    else
      flash.now[:alert] = "Não foi possível criar a tarefa."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @task.update(task_params)
      flash[:notice] = "Tarefa atualizada com sucesso."
      redirect_to tasks_path
    else
      flash.now[:alert] = "Não foi possível atualizar a tarefa."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    flash[:notice] = "Tarefa excluída com sucesso."
    redirect_to tasks_path, status: :see_other
  end

  def toggle_status
    @task.completed? ? @task.pending! : @task.completed!
    flash[:notice] = "Status da tarefa atualizado."
    redirect_back fallback_location: tasks_path, status: :see_other
  end

  private

  def set_task
    @task = current_user.tasks.find(params[:id])
  end

  def filtered_tasks
    case @filter
    when "pending"
      current_user.tasks.pending
    when "completed"
      current_user.tasks.completed
    else
      current_user.tasks
    end
  end

  def task_params
    params.require(:task).permit(:title, :description, :status, :priority, :due_date)
  end
end
