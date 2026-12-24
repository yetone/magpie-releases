cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7424"
  sha256 arm:   "b20c3a5c7c56eaf5d9b5aadc6f07a75460b627ceeac67ee59635321035519dfe",
         intel: "f1d19ae3f06bb17dd830db2d4d76d600cc23268083e947574ed5219072015cb7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
