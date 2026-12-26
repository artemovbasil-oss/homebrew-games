cask "kickflip" do
  version "1.0.2,392"
  sha256 "b94831665846692b4315c0e40dc3d1dde9f08ad5b45ded7202a1a7ad2d30c671"

  url "https://github.com/artemovbasil-oss/homebrew-games/releases/download/kickflip-#{version.csv.second}/Kickflip-Mac-#{version.csv.second}.zip"
  name "Kickflip"
  desc "Action runner starring a skateboarding crocodile"
  homepage "https://github.com/artemovbasil-oss/homebrew-games/"

  depends_on macos: :sonoma

  app "Kickflip.app"
end
