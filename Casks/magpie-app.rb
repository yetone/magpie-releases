cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6499"
  sha256 arm:   "3bdd82e500efd69aa68f4356849f4e8895de1e99ced3d88c900a0046ab8fc298",
         intel: "a809a2ea034407881e97d48170c32eda67a4ca4daef9e5593e7ff8d35312c880"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
