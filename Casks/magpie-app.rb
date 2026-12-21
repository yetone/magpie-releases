cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7026"
  sha256 arm:   "abbc3da7e103106bf4ba1ebe714c4a7e4631ac11767b28ba6f9fba840db26bfe",
         intel: "3807de51e462ba233e664fb23be84dc5b47843cf1800cd6a4e94ffd5c4c640b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
