cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6764"
  sha256 arm:   "f700171677f63dcae0ec3248d1da9c0fe03d2649d32f4a7b5eb650a779d9e511",
         intel: "897ba290a1af2c8ae6494d75c99948f8ea9c97feaed94d170fb078ad1dffe28d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
