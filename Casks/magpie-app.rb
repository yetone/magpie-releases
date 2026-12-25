cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7594"
  sha256 arm:   "5f35572105275fb839f17aa12b600ddc5ada90bc01fe6fd0d1d321fe05c63a8e",
         intel: "b024730542839614534f480159f612f7af5b7c05c46217cff38b9f38c84c38f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
