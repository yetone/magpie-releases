cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7292"
  sha256 arm:   "606bc825fffdcd01c121c4cdf9785f76be42013f83c3214b250e67651c482050",
         intel: "393d9774e97d6c00c13c360c9e2fcb1de10457ff5c97802cfd414accee97fe76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
