cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8056"
  sha256 arm:   "42b889995748f632a59515998069bea0882db8b3e4d707999d71ed106e193338",
         intel: "d58fa2f0cc16d9de8b69c0eb0cce2786a34537b383501dbeb7700a23a4721e30"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
