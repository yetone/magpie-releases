cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7700"
  sha256 arm:   "e2a5af3895fe7ea4fc9daafde5d609ab1b15c97468f08318dbff3aa1c920c79b",
         intel: "2a96231750658a661e1e534336a98b2dc35a92a9d0dc540101ddb9f5dc546ceb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
