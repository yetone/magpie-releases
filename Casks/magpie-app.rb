cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8229"
  sha256 arm:   "47c66ceadf0f3ff573aaa0f0e9079b1716c399d70b8d360ed6851e3ce1a2f6fa",
         intel: "beecb3b1bfd4284009d3a5e029d91ed6eea47bdd0adc96ba1bf001cd0cae05ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
