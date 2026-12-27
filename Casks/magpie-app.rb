cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7823"
  sha256 arm:   "2297ce8d2545b9881633a0750a9f3417f44acb77e25737d261bf629845c1d290",
         intel: "89e0d67aa806e2cc8022da97ad471d7222424d2e32af6ad97a48491feb543fec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
