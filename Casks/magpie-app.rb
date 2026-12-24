cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7466"
  sha256 arm:   "60c920e2f6243a240da5c99e547e26205de27eff231744f97936066cf0293d07",
         intel: "83ac19cf88f5875b31760e02f52cb4d3be70658d013b7ee7e79dc3c24a00bb01"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
