cask "omninput" do
  version "1.7.10"
  sha256 "bdb731bc382b50209ae2bc18fdffde1c330e1ce9aa8be920cdbeb5051145da65"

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
