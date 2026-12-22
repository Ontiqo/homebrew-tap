cask "quidex" do
  version "1.1.1"
  sha256 "79e9a7dd22319486817284a094cfe0bac1c1659bf6a7569fdf5c0ebc5ad685bf"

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
