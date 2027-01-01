cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8206"
  sha256 arm:   "c7013fd65e6b654594fcad9fa98e075e574d31f0a91fdf3edba19a07cddd9839",
         intel: "f2bac0f25169eb827b14f56ba7d80429e5e21f85df69f8dcfd531162a9417bba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
