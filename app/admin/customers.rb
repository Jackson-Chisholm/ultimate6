ActiveAdmin.register Customer do
  permit_params :name, :phone, :email, :avatar, :password, :password_confirmation

  index do
    selectable_column
    id_column
    column :name
    column :phone
    column :email
    column :avatar do |customer|
     image_tag url_for(customer.avatar), size: "50x50" if customer.avatar.attached?
   end
    column :current_sign_in_at
    column :sign_in_count
    column :created_at
    actions
  end

  filter :name
  filter :phone
  filter :email
  filter :avatar
  filter :current_sign_in_at
  filter :sign_in_count
  filter :created_at

  form do |f|
    f.inputs do
      f.input :name
      f.input :phone
      f.input :email
      f.input :avatar, as: :file
      f.input :password
      f.input :password_confirmation
    end
    f.actions
  end

end
