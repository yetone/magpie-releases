cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5529"
  sha256 arm:   "fe54de1bdcfb30b9dab48e289a2196131aa2f19caef7b1a612456d4867841e9f",
         intel: "91d869139005a16acee1a1a1aa448639c59954674904801dc0d13c7167b7a05f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
