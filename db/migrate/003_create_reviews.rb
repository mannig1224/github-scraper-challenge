class CreateReviews < ActiveRecord::Migration[7.1]
  def change
    create_table :reviews do |t|
      t.integer :github_id, null: false
      t.string :author
      t.string :state
      t.datetime :submitted_at
      t.references :pull_request, foreign_key: true

      t.timestamps
    end
  end
end
