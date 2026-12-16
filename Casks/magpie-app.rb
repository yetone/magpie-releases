cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6607"
  sha256 arm:   "8ca7ce72f523a16df2c590b02683e9ed15e6dc0fe288b701c482130c46bcf9a2",
         intel: "58f6424504f1e834db91910d662d3bf60a1f08e8a4e42cae856e0004ce286b87"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
