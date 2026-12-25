cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7675"
  sha256 arm:   "48ff245eb3c699a4f7151b9bed4c8f484a131dffe679735c5e0c162b7572f921",
         intel: "f3239b7dd93ca43651276243a570908dc4f2e6010b3b8ebe4f800b30d1f6b760"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
