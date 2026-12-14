cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6434"
  sha256 arm:   "da9a942e81a9224b51090f2281f22176089c2ad5d4c35be55fa73db3f98b66f1",
         intel: "02def7a6b8659cc6bf182b67f4aa7a489a838b1f319274e4bf1e7f9c17fde954"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
