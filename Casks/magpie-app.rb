cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7098"
  sha256 arm:   "78da21daa2e89cfad25728e922cf28d92834f2424787d3bdb91cee399a965fd5",
         intel: "2c03833033bd82ac5d395408e5d2191da35af57741c02bff6292b43a3bb0cd33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
