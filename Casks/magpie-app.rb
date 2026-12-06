cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5833"
  sha256 arm:   "76bc45175c924b31ac011dd7cc2c9ced5e5efee87441c510f675ffcece5a4673",
         intel: "04bb1a5e61a680e62aecc2609a2184e8fbc488391562d60a7e119aafd2d1f03d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
