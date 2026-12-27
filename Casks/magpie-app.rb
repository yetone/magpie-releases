cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7887"
  sha256 arm:   "39e2811ed03af2d573b695a1b09ea01ac70271921ba35a8e25e83bd974a0e7b3",
         intel: "497770ccfd07632f3f04b919ea5b4e1d9885d71ad7b88bb04634eef62eda4f42"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
