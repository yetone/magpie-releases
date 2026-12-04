cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5680"
  sha256 arm:   "d76c412f4c108b25d43a4174222b7a7638d945d7cd99a5e29f0d0897366df4f7",
         intel: "d023512ec715a103c95017d3783a9249f68b28cfbadcbfd1d4ca20b5edcbdef4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
