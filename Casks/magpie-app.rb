cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5271"
  sha256 arm:   "f4c63345769ba59155f317cd24044529dc88c6ae50233aa3d6d5f8e2b60cbc5c",
         intel: "8e58da8fe774d062e2ea383da7affa6957ceb45ae82647ae7efd449a88bf0afd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
