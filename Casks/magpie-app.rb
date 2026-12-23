cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7184"
  sha256 arm:   "882bc56605c8ca9b8d03a5ffb6a2154f1e41379fd663a2779c0262ca66cbc89d",
         intel: "5701b2795f63eecb590bb6a2eb3a953d5bfff7c7051c202efb79e8b429d5569f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
