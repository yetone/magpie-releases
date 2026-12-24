cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7443"
  sha256 arm:   "14f328ac3eff8e65d1c5cf6e45b34771a06b22a5d1e51e11bb5c2d26505a9cf8",
         intel: "96696482c2e98ed4a7d1c85acb7db69928392fdf4da998a116b96295f4b4189b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
