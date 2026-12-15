cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6570"
  sha256 arm:   "482ea7e5146238cfdbfe73e205220cbbf8a742e655dc76e52db88f8f09b39828",
         intel: "3ead42d7eb578488074591873f02c1da477497ab4fb51126b6350580ec96a7f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
