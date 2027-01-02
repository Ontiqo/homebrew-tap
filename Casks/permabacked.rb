cask "permabacked" do
  version "1.0.10"
  sha256 "b481d4d9dd0bf02e59ffa61a4b5ff226c48e91aeb82785f928d378bf2acd9453"

  url "https://download.permabacked.app/#{version}/permabacked-#{version}.dmg"
  name "Permabacked"
  desc "Backs up folders and checks that they restore"
  homepage "https://permabacked.app/"

  livecheck do
    url "https://download.permabacked.app/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Permabacked.app"

  uninstall launchctl: ["com.ontiqo.permabacked.daemon", "com.ontiqo.permabacked.tray"],
            quit:      "com.ontiqo.permabacked"

  # Removing the saved settings also removes the passwords of the backups, so it is not done here.
  caveats "Save the Recovery Kits before deleting /Library/Application Support/Ontiqo/Permabacked: the backups can't be opened without them."
end
