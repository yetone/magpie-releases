cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6977"
  sha256 arm:   "b205e47fa6b6aedf5ced9e83776c650ade3c88b8ba12b754287ed5a780515bf5",
         intel: "b97b2cb4f82fa3df6d92f79263a1f5135233b28237c11d38061756e45bccc3b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
