cask "quidex" do
  version "1.1.5"
  sha256 "36a6ba5b44e7dd398c42020004df2a3155f03b5aa51427876ce1cb7ff9847a40"

  url "https://download.quidex.app/#{version}/quidex-#{version}.dmg"
  name "Quidex"
  desc "Organises files into folders and names by what they are, with local AI models"
  homepage "https://quidex.app/"

  livecheck do
    url "https://download.quidex.app/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "Quidex.app"

  zap trash: [
    "~/Library/Application Support/com.ontiqo.quidex",
    "~/Library/Application Support/Quidex",
    "~/Library/Caches/com.ontiqo.quidex",
    "~/Library/Preferences/com.ontiqo.quidex.plist",
    "~/Library/Saved Application State/com.ontiqo.quidex.savedState",
    "~/Library/WebKit/com.ontiqo.quidex",
  ]
end
