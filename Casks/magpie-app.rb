cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5625"
  sha256 arm:   "d7cc7343154a6c30d4fc4aa8fc486d1a8c505e10ca376b2124ddc557de6cf82f",
         intel: "7aae0f8c6eec09f76b93b76d6c83861eb8a743c460bea51fee9961711f9e2e1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
