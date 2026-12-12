cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6328"
  sha256 arm:   "ae527c6754596fe789e53e09592a19310106ffb42bc8e4a0fd59fe5c6a30be0e",
         intel: "d185a29465e5304647b44ef007000d4e90389ac1b33c105d3fe4cbbb70498c4f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
