module AdminAuth
extend ActiveSupport::Concern
include Authentication
included do
    before_action :require_admin
end
private
    def require_admin
        # render json:{user: Current.user, admin: Current.user&.admin}
        head :forbidden unless Current.user&.admin.present?

    end 
end
