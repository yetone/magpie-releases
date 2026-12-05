cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5745"
  sha256 arm:   "353e0b938b157b2ae1950b2ab7a71f1c8aa241246f66bc2b606a23f0f537109c",
         intel: "1955f87e539470703dba1ce448acaa03ceeeab0f6248998bf5093bcb86eabab7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
