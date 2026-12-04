cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5689"
  sha256 arm:   "794d50d776671b729f054563b5783b49631d530ba327fb3d21b6d5707137e875",
         intel: "427d05a011569efe4ec06aacf4c85d299e93722754fb24c2491c6650c2d8c605"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
