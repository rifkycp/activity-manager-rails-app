class Activity < ApplicationRecord
    enum :status, { draft: 0, published: 1 }
    validates :title, presence: true
    validates :start_date, presence: true
end
