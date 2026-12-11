cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6234"
  sha256 arm:   "0372508fc6f48f7e5d112268900c22e0b3647b982d4600dca464d23e5279db1f",
         intel: "f842edac5c25fc71d6aa7e11ee772345460ae40827f49952d2493742405531e1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
