cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7960"
  sha256 arm:   "28bbad029b8baa9c9291fe94febc48ba2c39fa359a39e764e0c423c64e7be896",
         intel: "dd648f8923e8b8ebfd906c4c6f852f2bbdd0a76f256a48654297c8fbaf7e03c2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
