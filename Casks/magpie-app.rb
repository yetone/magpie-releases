cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5391"
  sha256 arm:   "835f53c94d780ec2bda45988c7f639dc440ef4375d0f13b580e8eabd0270d224",
         intel: "665f10480acd04791a1ba3bd2493c33df717d3ad33e1898a265bfd465b8565e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
