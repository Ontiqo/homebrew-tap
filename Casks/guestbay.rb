cask "guestbay" do
  version "2.0.3"
  sha256 "eb7cee01986e9315a1b27b3fe77cf23051549abf36f5b7934a49bf894b15f0e5"

  # Intel and Apple silicon Macs with macOS 13 or later (macOS virtual machines need macOS 15 on Apple silicon).
  depends_on macos: :ventura

  url "https://download.guestbay.app/#{version}/guestbay-#{version}.dmg"
  name "Guestbay"
  desc "Create and run QEMU virtual machines"
  homepage "https://guestbay.app/"

  livecheck do
    url "https://download.guestbay.app/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # This edition uses the QEMU on the Mac (it finds Homebrew's).
  depends_on formula: "qemu"

  app "Guestbay.app"

  zap trash: [
    "~/Library/Caches/app.guestbay.desktop",
    "~/Library/HTTPStorages/app.guestbay.desktop",
    "~/Library/Preferences/app.guestbay.desktop.plist",
    "~/Library/Saved Application State/app.guestbay.desktop.savedState",
  ]
end
