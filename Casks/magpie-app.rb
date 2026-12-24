cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7399"
  sha256 arm:   "8a18af2262cee2ff428e354b942d20d7b9da3a3f83f2bc5c7fabfb925c6f4e76",
         intel: "eec741bd4815bfaac1679b69cdea351b7ded427d5bf907e54a4c6972c91612ae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
