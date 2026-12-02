cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5373"
  sha256 arm:   "077da5170880683a614cd643f4feaeff5c5a7d74da8e5bcf32226a4b98b34a96",
         intel: "5e5751ca4ee5e21038ec4dcee5ccb3b0bb16e9c11320c1ce36041a57235c8cfc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
