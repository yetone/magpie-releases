cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7202"
  sha256 arm:   "8f7d2adc696618236cd9fb1f148788499cf8feaa648d7a23152e7b907c430503",
         intel: "67f76f6ae3d1a575514084b6b7985ee3246779295a06fe08fc1be43fd5699b9e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
