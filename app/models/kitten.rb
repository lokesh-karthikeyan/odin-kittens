class Kitten < ApplicationRecord
  validates :name, presence: true, uniqueness: true, length: { minimum: 3, maximum: 15 }
  validates :age, presence: true
  validates :cuteness, presence: true
  validates :softness, presence: true
end
