cask "echofiles" do
  version "1.6.2"
  sha256 "c752366f0252eb5d92c163cb0cd20c5ae835e2a0059fb42d86494b1eb2cd63a9"

  url "https://download.echofiles.app/#{version}/echofiles-#{version}.dmg"
  name "Echofiles"
  desc "Keeps folders in sync between your own computers and phones, peer to peer"
  homepage "https://echofiles.app/"

  # the app updates itself (Sparkle, the signed appcast on download.echofiles.app)
  auto_updates true
  depends_on macos: :ventura

  app "Echofiles.app"
end
