class TodosController < ApplicationController
  before_action :set_todo, only: [:show, :update, :destroy]

  # GET /todos
  def index
    # Επιστρέφει μόνο τα todos του τρέχοντος χρήστη
    @todos = Todo.where(created_by: current_user.id)
    render json: @todos
  end

  # POST /todos
  def create
    # Δημιουργεί todo και βάζει αυτόματα το ID του χρήστη
    @todo = Todo.create!(todo_params.merge(created_by: current_user.id))
    render json: @todo, status: :created
  end

  # GET /todos/:id
  def show
    render json: @todo
  end

  # PUT /todos/:id
  def update
    @todo.update(todo_params)
    head :no_content
  end

  # DELETE /todos/:id
  def destroy
    @todo.destroy
    head :no_content
  end

  private

  def todo_params
    # Επιτρέπουμε μόνο τον τίτλο (το ID μπαίνει αυτόματα)
    params.permit(:title)
  end

  def set_todo
    # Βρίσκουμε το todo και ελέγχουμε αν ανήκει στον χρήστη
    @todo = Todo.where(created_by: current_user.id).find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { message: 'Not found' }, status: :not_found
  end
end