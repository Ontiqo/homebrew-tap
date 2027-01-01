cask "guestbay" do
  version "2.0.2"
  sha256 "212d46c1e1bd2a8c7aa5f2beaaa2f448b88fa65c4487ece474123299c5eca9a5"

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
