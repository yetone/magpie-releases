cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5302"
  sha256 arm:   "bc6615d6a48805b6758e44a80b3c40b9f83b6ca252cd30782ab10f964c9bbca7",
         intel: "1f4e4addc45c3551a1ae78e3e25f35f2ccd8848fce8fa513d2b967211a0fc093"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
