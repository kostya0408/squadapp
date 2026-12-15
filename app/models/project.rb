class Project < ApplicationRecord
   belongs_to :project_status, class_name: "ProjectStatus", optional: true
end
