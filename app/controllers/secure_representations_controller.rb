class SecureRepresentationsController < ActiveStorage::Representations::ProxyController
  include Authentication

end
