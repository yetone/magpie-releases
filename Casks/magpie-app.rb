cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5558"
  sha256 arm:   "7b1a12bfc61d0110bd793785ae30fc10491cb431b663a109b3609b341f6e973d",
         intel: "6ba1ac01e96ffb4247db12fc0ad1a1005159865e2ac3345129236ca44c6ff793"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
