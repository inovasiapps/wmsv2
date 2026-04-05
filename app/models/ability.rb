class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new

    alias_action :bulk_destroy, to: :destroy
    alias_action :edit, to: :update
    alias_action :new, to: :create

    if user.roles.exists?(name: "Super Admin")
      can :manage, :all
      return
    end

    user.roles.includes(:role_accesses).each do |role|
      role.role_accesses.each do |access|
        RoleAccess::ACTIONS.each do |action|
          next unless access.public_send("can_#{action}")

          can action.to_sym, access.resource.to_s.to_sym
        end
      end
    end
  end
end
