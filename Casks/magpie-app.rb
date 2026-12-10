cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6081"
  sha256 arm:   "855c36ce9180166a818ddbdc3e7ad3e487150b2ebc890f26fc99539f8a561c97",
         intel: "d46ab33154ae6628712a2865bb4732d3b9aafdd105baede7a534f530b2be4013"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
