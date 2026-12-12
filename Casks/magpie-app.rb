cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6323"
  sha256 arm:   "e2628659327b69e57f9d7eec5d38866ae3812eb49c44d20cbb826b3968790bba",
         intel: "54c28a04307176d82437c5bb0b0219a7d4dcd34e14c201744008e9eee0fa55b2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
