
class CreatePullRequests < ActiveRecord::Migration[7.1]
  def change
    create_table :pull_requests do |t|
      t.integer :github_id, null: false
      t.integer :number, null: false
      t.string  :title, null: false
      t.datetime :updated_at_github
      t.datetime :closed_at
      t.datetime :merged_at
      t.string  :author
      t.integer :additions
      t.integer :deletions
      t.integer :changed_files
      t.integer :commit_count
      t.references :repository, foreign_key: true

      t.timestamps
    end

    add_index :pull_requests, :github_id, unique: true
  end
end
