cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6497"
  sha256 arm:   "0c7149c7abe8bc0d085f8cc2cbcc6aa61766ab00424f8ed545de79d16b6a0805",
         intel: "a754bc151b018afa11597c85e43450a23b35952356f8d798e3e26c354b891ba1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
