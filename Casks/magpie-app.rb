cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7100"
  sha256 arm:   "0e7d43e370d141ad117a840171f056e3d01e84f82e3b457201bbb18e8b0e1c02",
         intel: "146d6bf9802b4f4f4ce5537359d3099929705c2f5c10d54d0a73a670e327295f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
