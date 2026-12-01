cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5303"
  sha256 arm:   "1fa740a37e67f06244de0a33b8f7f334b85e00b9fc1cf47e06d629104b20b7e6",
         intel: "4d3e6f0fbb4c858abd59cf5a2c643a447d76780b4a47f4fa07c92f315393517f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
