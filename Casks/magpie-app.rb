cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6476"
  sha256 arm:   "4e99eda8989822b74538ca391866d0b014e5f671e4538ed6eea21f0fc1b93fdb",
         intel: "22297ac0284648eff7f47dd3a873111348e1e617413ece5c7fb1535f2a0c8f9a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
