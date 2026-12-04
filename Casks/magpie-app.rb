cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5601"
  sha256 arm:   "40f861a2a9489180d6fa170a36763e583439146fca2954a26fc5f32c1f55b1e5",
         intel: "fe1d55aaf92c1592f3d2e7f5cf6c6a4e2f691e145e7832018540b0f09c0ef14b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
