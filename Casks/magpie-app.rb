cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8128"
  sha256 arm:   "9a00a4fe206714f1c55e556c2c58429e91b2b8550eff3cfb2508d92353cdd057",
         intel: "65910ef18a9c305ec7908f8bd0ac6ee7be95814eca085dfa3de500fa7e6dbd78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
