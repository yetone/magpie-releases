cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7601"
  sha256 arm:   "7a659de5be931f1066b9a05a29f3418a07c405d8860ca3e0307317194f77c174",
         intel: "c350ee548dc42fc38c719fd8a23b56f795de53eff77303adff9d11e6a75f4520"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
