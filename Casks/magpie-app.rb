cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5235"
  sha256 arm:   "c0e66f87179f7722ec125978b0980797dffed8b09c4d303e6b866636ebbf47f3",
         intel: "029629ccbda96b3ba1dbeb94c8e8f0606c1b7715b97e63d16bfc6ce8dca4944e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
