cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5543"
  sha256 arm:   "5dc897730731a6a7f1cf58f472fe675d04f49c7b48761823ab0c30c6739eb08a",
         intel: "cafcef5f5904e53fb382ac9520c388481f08863ffc4e20cfb5c760beba9d5f13"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
