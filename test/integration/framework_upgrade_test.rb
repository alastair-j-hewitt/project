require 'test_helper'

class FrameworkUpgradeTest < ActiveSupport::TestCase
  test 'the application loads its classes and connects to SQLite' do
    Rails.application.eager_load!
    assert_equal 1, ActiveRecord::Base.connection.select_value('SELECT 1')
  end

  test 'Sprockets can resolve the JavaScript and CSS used by the layout' do
    %w[application.js application.css].each do |filename|
      assert Rails.application.assets.find_asset(filename), "Missing #{filename}"
    end
  end
end
