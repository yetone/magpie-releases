cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5294"
  sha256 arm:   "7b6c239aeed9d5449972225d80597ea7b1b4a463ac985df7d284a916a022f892",
         intel: "6a93515433e291e461035c336b8c8f7d1fe2a17ec731f27ae82bd013232f8273"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
