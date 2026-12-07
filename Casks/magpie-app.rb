cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5882"
  sha256 arm:   "36609205ef897e8b813856e922233a9a4718898959fb910da9db94c1cf459268",
         intel: "00fa4097dde1132f41c3dece9abfe8170fc2d58fd7de71f155812b0c4c610931"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
