cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7207"
  sha256 arm:   "41a6a381828f8c3cd25316b651193e80cb6197488a4d1945f1391e1bc72edf3a",
         intel: "43dc073616976bfd33a0af00d922bb7745d8f639f7713cd772b0a94f9b635092"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
