cask "pastry" do
  version "1.1.1"
  sha256 "a7cae3521a08361d6a8559286b21f1bcb6742e6fd949a36c0bc91f1664b46405"

  url "https://github.com/H3XY/Pastry/releases/download/v#{version}/Pastry-v#{version}.zip"
  name "Pastry"
  desc "Clipboard history for the menu bar, like Win+V on Windows"
  homepage "https://github.com/H3XY/Pastry"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Pastry.app"

  uninstall quit: "local.pastry"

  zap trash: [
    "~/Library/Application Support/Pastry",
    "~/Library/Preferences/local.pastry.plist",
  ]
end
