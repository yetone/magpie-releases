cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8070"
  sha256 arm:   "ee3600b9d89214d9fe775bc1d45fecc64560bbeaf78bd760a69bc480a158ade1",
         intel: "413d7134b29c7c79b3125deaaf5e739eec2c5d6cd90b2977f70bb6db46c3946c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
