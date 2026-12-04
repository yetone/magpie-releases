cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5656"
  sha256 arm:   "285bdb2d485bb5bb292ad98bd5e941e3993c7fef613ee8f993520e918b38f58b",
         intel: "5c5cdd3d257361cbc973be90e1a06da4198413161274eef8c60693984a1ff6e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
