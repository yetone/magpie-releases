cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7892"
  sha256 arm:   "7f5928cdaf192042db466f877cf05210ec022b5a06037f8cb22eb3ec2cadb409",
         intel: "fc20fef11712483ec738c9575808697a644b3844bcbc15bd7afb80acb81dab0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
