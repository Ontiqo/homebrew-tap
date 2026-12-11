cask "guestbay" do
  version "1.9.0"
  sha256 "fc7da33bcd31ece30774e6614c4321eef22d2b6769bc8c5a2abccf748da56560"

  # Intel Macs need macOS 13 or later; Apple silicon Macs need macOS 15 or later.
  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on macos: :ventura
  end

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
