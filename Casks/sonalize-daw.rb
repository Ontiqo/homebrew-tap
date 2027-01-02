cask "sonalize-daw" do
  version "1.1.1"
  sha256 "fb4822ec6a42b5e41ba5ec682cd474f65798bb4d5d58de315dd69927cb438dc5"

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
