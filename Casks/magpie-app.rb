cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8250"
  sha256 arm:   "44688fd5a8fa68e14e00bca84f6c262467fcd8710f160a6ccbd4fbbf06e72fcb",
         intel: "05b3eb801066b1ea23bd79536b9c73e0833e2c8abff05665fed88d3840c8dc7d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
