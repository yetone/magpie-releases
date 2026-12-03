cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5518"
  sha256 arm:   "6bc158dbeb4276f110f8e20457a1699706335ce22452182a32c8cb2199db4cac",
         intel: "9e8df6c9318dab5080026d7200b49096c47a9e33f14682b092ea90e8c57d56e7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
