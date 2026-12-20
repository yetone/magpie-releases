cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6871"
  sha256 arm:   "6cf080b3721c2fce3bcf52055482894b130458111239a82abdb0f018ead06833",
         intel: "69d3224814e83277d1eee1da6536b9b4dd49b66aca1c88b8bc9bdca9aa48715a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
