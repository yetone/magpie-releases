cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6616"
  sha256 arm:   "ad4b66dec1b7ed3aaa36613cbfbbd930d51b29a3feb45a6dc70a233fa6bee9cc",
         intel: "a0954b2b18179c50053aa605180acabb4f30d2154b28f2cafa9524877450deff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
