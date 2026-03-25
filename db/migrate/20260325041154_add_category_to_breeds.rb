class AddCategoryToBreeds < ActiveRecord::Migration[7.2]
  def change
    add_reference :breeds, :category, foreign_key: true
  end
end
