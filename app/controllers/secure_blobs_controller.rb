class SecureBlobsController < ApplicationController
  # Your `include Authentication` from ApplicationController runs automatically here!
  # Add an admin check if regular users can also sign in:
  before_action :require_admin

  def show
    blob = ActiveStorage::Blob.find_signed!(params[:signed_id])

    # Streams the private file directly from DigitalOcean Spaces through Rails
    send_data blob.download,
              filename: blob.filename.to_s,
              type: blob.content_type,
              disposition: "inline"
  end

  private

  def require_admin
    # Adjust this to match your Authentication concern's helper (e.g., Current.user)
    head :forbidden unless Current.user&.admin?
  end
end
