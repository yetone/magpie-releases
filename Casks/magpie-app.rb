cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6252"
  sha256 arm:   "881082bc9113a08100cb22a359e721ef8fba1961771bc70b8d7a55bcf61338d7",
         intel: "9d553545dfb74e3abd733950211fd3fb9fda662f5125d491f84912df1420fe28"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
