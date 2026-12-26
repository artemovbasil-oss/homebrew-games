cask "kickflip" do
  version "1.0.2,393"
  sha256 "fd2db4b83be8666e8f412828552d7fe4c4d78836c32ef2b5058d338dbef7b9bf"

  url "https://github.com/artemovbasil-oss/homebrew-games/releases/download/kickflip-#{version.csv.second}/Kickflip-Mac-#{version.csv.second}.zip"
  name "Kickflip"
  desc "Action runner starring a skateboarding crocodile"
  homepage "https://github.com/artemovbasil-oss/homebrew-games/"

  depends_on macos: :sonoma

  app "Kickflip.app"
end
