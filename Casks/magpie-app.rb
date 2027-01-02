cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8272"
  sha256 arm:   "40858930393e05ed99fcdadad6112b3c5513720e733472b14010c2a0aefc0f47",
         intel: "bac09804d97ba1e493d8bd00c8c3254910ea29c7410312780d5d2b61cd60191b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
