cask "quidex" do
  version "1.0.0"
  sha256 "e4064323614d6000793988c842c02a5c5465f4521a2330bb24102351cd38e043"

  url "https://download.quidex.app/#{version}/Quidex_#{version}_universal.dmg"
  name "Quidex"
  desc "Organises files into folders and names by what they are, with local AI models"
  homepage "https://quidex.app/"

  livecheck do
    url "https://download.quidex.app/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :ventura"

  app "Quidex.app"

  zap trash: [
    "~/Library/Application Support/Quidex",
    "~/Library/Caches/com.ontiqo.quidex",
    "~/Library/Preferences/com.ontiqo.quidex.plist",
    "~/Library/Saved Application State/com.ontiqo.quidex.savedState",
    "~/Library/WebKit/com.ontiqo.quidex",
  ]
end
