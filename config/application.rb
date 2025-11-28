module ScheduleApp
  class Application < Rails::Application
    config.load_defaults 7.2

    # 日付・時刻を日本時間で扱う
    config.time_zone = 'Tokyo'
  end
end
