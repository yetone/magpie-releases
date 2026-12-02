cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5392"
  sha256 arm:   "0bc19fcea1c18c8db34638c83391960bc0895291e1804c3a0eaa63f503f07a49",
         intel: "abea8ba95439b682988dd5baa0f462f6dd90cebbab2068943a91f65aec8ea901"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
