cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6573"
  sha256 arm:   "116b88473e1c583326b79220f6431b7c10a5bdaa5ee7bad42993eef34520d183",
         intel: "c0900053782d93c5a0ccce76812e1c1f54b3c62c674ab974df3a5c8306ab3f40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
