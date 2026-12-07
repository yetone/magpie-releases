cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5906"
  sha256 arm:   "8c564645ca17f1a3120a10731925e2b6fa8e210881bbdfd31d8dcf9cf57effdd",
         intel: "cb2d3aab6f4eac4927652d8fae0d305262b5b6a7e2473ceb1ffe00867c8510e2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
