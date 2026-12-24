cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7349"
  sha256 arm:   "6eed8822704f40a2a11dc1b7a10de8bf7373f56a91c10052db87b46512543674",
         intel: "12c33a23fdef3d023745a7f4ab92c6e6df4a3d2b11b370b78d8183d917d3a5dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
