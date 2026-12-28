cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7912"
  sha256 arm:   "330e019f4b6f1114d332110243cc13cdf85efe461f2a7b7bf2f1e74a7fce22e0",
         intel: "722d4f8314fea004a83632aa8b5699f8bbf2009bb3efea13abe50d6b0910e43e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
