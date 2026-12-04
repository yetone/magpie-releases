cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5673"
  sha256 arm:   "89fde945f585f60df0f09a5acd4ce714b32032eb2eac4b7b22aa061f3fd2156f",
         intel: "eecbb618ae015f943cc90929c350e6b75397f0635ae826d377c79dd1e4ad7fbe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
