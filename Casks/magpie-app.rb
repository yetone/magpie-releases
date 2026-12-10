cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6155"
  sha256 arm:   "f22a7ef1a26ca2e7ffa61644b4b4b973e8af20bd54450c864e76e975d8d00d36",
         intel: "299b5d8e7a1d8d784f3512f5a16883a29b49b81e1148ade2bbab42c0b839287a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
