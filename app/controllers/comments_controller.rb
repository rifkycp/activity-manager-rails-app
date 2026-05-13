class CommentsController < ApplicationController
  before_action :set_activity
  before_action :set_comment, only: [ :edit, :update, :destroy ]

  def create
    @comment = @activity.comments.build(comment_params)

    if @comment.save
      redirect_to @activity, notice: "Comment was added."
    else
      redirect_to @activity, alert: @comment.errors.full_messages.to_sentence
    end
  end

  def edit
  end

  def update
    if @comment.update(comment_params)
      redirect_to @activity, notice: "Comment was updated."
    else
      redirect_to @activity, alert: @comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    @comment.destroy!
    redirect_to @activity, notice: "Comment was removed.", status: :see_other
  end

  private

    def set_activity
      @activity = Activity.find(params[:activity_id])
    end

    def set_comment
      @comment = @activity.comments.find(params[:id])
    end

    def comment_params
      params.expect(comment: [ :content ])
    end
end
