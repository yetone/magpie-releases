cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5884"
  sha256 arm:   "94007af842298b25e104b839b30c16e43a0feffaf7677a54fc8d4559d1e9d939",
         intel: "78b6af81842e79dc9e78636cc23b75919c83cb84ed97080d92259b4339619d3f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
