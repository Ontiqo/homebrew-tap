cask "echofiles" do
  version "1.6.1"
  sha256 "cb663a590b64bd2d4367f63ac913ab4a248b4cb6e4375c84729941fa821966e4"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
