cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6674"
  sha256 arm:   "f1b8f2077b46f67d5b6b1e099436006f0bff376bb3987e00e13e36d2328d4171",
         intel: "5acb5bba7475b6581067bab7526e48664493ebd84736665974efffd13f6966c0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
