# db/migrate/001_create_repositories.rb
class CreateRepositories < ActiveRecord::Migration[7.1]
  def change
    create_table :repositories do |t|
      t.bigint :github_id, null: false
      t.string :name, null: false
      t.string :html_url, null: false
      t.boolean :private, default: false, null: false
      t.boolean :archived, default: false, null: false

      t.timestamps
    end

    add_index :repositories, :github_id, unique: true
  end
end
