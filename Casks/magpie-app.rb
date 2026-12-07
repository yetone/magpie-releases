cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5896"
  sha256 arm:   "804f9a6308d0f8b8d63e6ff2093124031bec280e89bbd63ecd3949f1f5dd3d66",
         intel: "678fcf93891eb376c115c9d59e5e22fe185f66015599ef758bc6dd6fc9fda9c6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
