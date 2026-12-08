class AddYearAndTermToSeasons < ActiveRecord::Migration[8.1]
  class Season < ActiveRecord::Base
  end

  TERMS = { "voorjaar" => 1, "najaar" => 2 }.freeze

  def up
    add_column :seasons, :year, :integer
    add_column :seasons, :term, :integer
    add_index :seasons, [:year, :term]

    Season.reset_column_information
    Season.find_each do |season|
      next unless (match = season.name.match(/\A\s*(voorjaar|najaar)\s+(\d{4})\s*\z/i))

      season.update_columns(year: match[2].to_i, term: TERMS.fetch(match[1].downcase))
    end
  end

  def down
    remove_index :seasons, [:year, :term]
    remove_column :seasons, :term
    remove_column :seasons, :year
  end
end
