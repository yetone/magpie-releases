cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5382"
  sha256 arm:   "94b3b7848f0264192e04e4ff56dd9924efaea1ebaaabf7deadd554a1e6129639",
         intel: "67215eba295ecba679287596faf0e4d4c7043c506d0d29c83daae18e318f3610"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
