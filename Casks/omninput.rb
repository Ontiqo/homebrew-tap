cask "omninput" do
  version "2.0.0"
  sha256 "31c1d14cc5acc41d2b134b5b631719ab19a6f782f7406457c0ffbd115922239b"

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
