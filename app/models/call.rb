class Call < ApplicationRecord
    validates :name, presence: true, allow_blank: false 
    has_many :attendances
end
