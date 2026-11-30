cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5231"
  sha256 arm:   "11449fb620cd164ff93ffa9d186fe8fe62c4f395d1b1c6317c786f8eebd1d550",
         intel: "eaacb32e806d027efaa76243c9ad7d474e36dd400c05d46f8a3a0237f7011640"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
