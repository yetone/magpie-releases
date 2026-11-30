cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5153"
  sha256 arm:   "982c014abbb8b108f804255901da5b60f33c59e8261d79bcd8781bde2acbf7c1",
         intel: "cdaee992dc702bf0c640d27e61c670e9f610a818835d3f7e4cebb1d797c65554"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
