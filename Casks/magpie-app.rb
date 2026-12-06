cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5813"
  sha256 arm:   "2776466f15a8c983a52c72799eb908fbeed8d4689b300862a76882073966a9db",
         intel: "0243c3a15612ea0aece4c0f675c9a32807356906eca08738a48e3afb0f8fecda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
