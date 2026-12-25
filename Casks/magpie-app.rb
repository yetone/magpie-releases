cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7616"
  sha256 arm:   "4594999a3840268e2ecf02876e5ca19bb16d97d51e492468b93c9870d5e8ea36",
         intel: "1bcf19a7110349f7820a564dd6bbd4018fd6b2091e1e9235690db0c28b5f89d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
