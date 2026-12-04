cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5670"
  sha256 arm:   "c85cdcad5c4a80f663d0369501d0be7fd56078a34e4977391d6299c792ca72ea",
         intel: "fed08908dbcaf2253501106d6859ce78945623caea520fd81fc146f5a91395c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
