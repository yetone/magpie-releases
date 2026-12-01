cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5240"
  sha256 arm:   "381b9aa4ba4eb72c44a74e894de914e604b1ecd52c202a0cc18265992a3cba2f",
         intel: "cdada2e8a13e8735cf9f94a713d8403ae9de0bdb60aa966609127aeb9d8d8064"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
