cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6485"
  sha256 arm:   "8aad1ac658da05eb137e6369525b88a348a91d375b1c7ac24a6ac4e5ce919de4",
         intel: "40e28b1fdd4845129bfdb983dc8d00a2209d9555fe8fbeb7153757e46fe5c61d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
