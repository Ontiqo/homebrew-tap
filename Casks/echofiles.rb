cask "echofiles" do
  version "1.5.0"
  sha256 "3de95bdf2c40d4ee7e2a46fdd8962656ffc0a55c612793d0b46546fee6c7bed1"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
