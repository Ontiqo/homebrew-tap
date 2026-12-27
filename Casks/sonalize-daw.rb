cask "sonalize-daw" do
  version "1.0.9"
  sha256 "7f7b5f84e5846c1d9354b3eb1c791ecfc51f7a7e0c755847d75012167b1590fc"

  url "https://download.sonalize.app/plugin/#{version}/Sonalize-for-DAWs_#{version}_universal.pkg"
  name "Sonalize for DAWs"
  desc "Audio plug-in that shows how close a part is to another song"
  homepage "https://sonalize.app/plugin"

  livecheck do
    url :homepage
    regex(/Sonalize[._-]for[._-]DAWs[._-](\d+(?:\.\d+)+)[._-]universal\.pkg/i)
  end

  depends_on :macos

  pkg "Sonalize-for-DAWs_#{version}_universal.pkg"

  uninstall pkgutil: "app.sonalize.daw.pkg"
end
