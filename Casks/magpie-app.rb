cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7357"
  sha256 arm:   "22b534f4b8bb0134b02e3061121f3837040824beb643f6f8fd83305f53f1182a",
         intel: "fd044314974b0c569b6c946532dd41e5fd0a1d232d4beeced9a359a0c25e8a4c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
