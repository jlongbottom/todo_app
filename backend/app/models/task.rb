class Task < ApplicationRecord
    attribute :completed, :boolean, default: false
    
    validates :title, presence: { message: "Title is required" }, length: { maximum: 255 }
  
    validates :description, length: { maximum: 1000, message: "too long" }, allow_blank: true
  
    validates :completed, inclusion: { in: [true, false] }
end
  