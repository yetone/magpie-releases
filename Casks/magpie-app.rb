cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6590"
  sha256 arm:   "d518642d87e29a2f9cb2b5e1d5e5d19bef5d31ff9f6c7fb796876efeb7178e9f",
         intel: "a8f4fa2642016b828d07538c7d0072a8a7fe1f0cbaa945a7d032a19f638c49f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
