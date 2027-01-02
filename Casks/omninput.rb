cask "omninput" do
  version "2.1.0"
  sha256 "d1edf277d54d0d2af43e161414e09fb0afbaa807ac9920ac65ae3f1d19650ae2"

  url "https://download.omninput.app/#{version}/omninput-#{version}.dmg"
  name "Omninput"
  desc "Software KVM: one keyboard, mouse and monitor across several computers"
  homepage "https://omninput.app/"

  livecheck do
    url "https://omninput.app/download/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "Omninput.app"
end
