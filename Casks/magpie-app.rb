cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6273"
  sha256 arm:   "dd849d7ca3e9fd161c687aa73481625e951918034bb0e3dd4c58d997218909ad",
         intel: "bba63b59bc3fe5e236b0d942445d0d015b9224ea018d42ef98aa3d7d6cfd5740"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
