cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7846"
  sha256 arm:   "c88b360b911e1d9c9dde6c180ec95f1e1516ac93bd162b94e98722fb020313e5",
         intel: "9fb5cf0692b839edbb7dd17a129ba786c10173fda014205c1b24dc410dcf7474"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
