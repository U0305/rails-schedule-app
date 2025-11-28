class SchedulesController < ApplicationController
  before_action :set_schedule, only: %i[show edit update destroy]

  # 一覧
  def index
    @schedules = Schedule.order(:id)
  end

  # 詳細
  def show
  end

  # 新規フォーム
  def new
    @schedule = Schedule.new
  end

  # 編集フォーム
  def edit
  end

  # 作成
  def create
    @schedule = Schedule.new(schedule_params)

    if @schedule.save
      redirect_to @schedule, notice: "予定を登録しました。"
    else
      flash.now[:alert] = "予定の登録に失敗しました。"
      render :new, status: :unprocessable_entity
    end
  end

  # 更新
  def update
    if @schedule.update(schedule_params)
      redirect_to @schedule, notice: "予定を更新しました。"
    else
      flash.now[:alert] = "予定の更新に失敗しました。"
      render :edit, status: :unprocessable_entity
    end
  end

  # 削除
  def destroy
    @schedule.destroy!
    redirect_to schedules_url,
                notice: "予定を削除しました。",
                status: :see_other
  end

  private

  def set_schedule
    @schedule = Schedule.find(params[:id])
  end

  def schedule_params
    params.require(:schedule).permit(:title, :start_date, :end_date, :all_day, :memo)
  end
end
