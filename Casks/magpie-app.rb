cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6937"
  sha256 arm:   "b85e6b1b427c0b10c5b839f90a584000e6178eb71611e49728d9040c05d148b6",
         intel: "f56ae314664a50398109cfda430aa282a7d58c10709b80c5f3dfaa6a4c4a8b7d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
