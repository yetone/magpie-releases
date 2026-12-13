cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6398"
  sha256 arm:   "959a05c88af588df03c5a6a9554a42c97d9108e69bf9ec35d10167f4ecb6f5a2",
         intel: "3302dbe04b9255b17e5680b4c0cc76fd34aed47cc97e526204ce005ffc29a5ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
