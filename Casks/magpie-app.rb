cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5492"
  sha256 arm:   "90d50803e144b69180340b492d0f0806ac6b24620ba3d59568f499a9c496f0f8",
         intel: "8dc72fdfb082705a2310757a4acf8f9da015b9f7f4d3dcafecc434dd33481ae4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
