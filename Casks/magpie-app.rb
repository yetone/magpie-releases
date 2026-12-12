cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6331"
  sha256 arm:   "0f46afeb631e1017c869b5d806526b19278baf0cc3f241e573f32062bf7c12c6",
         intel: "e62368b8507f4be09ee567523194aa4dddbcd34a4eb13d92ba2e45401e5e6e5b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
