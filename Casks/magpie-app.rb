cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8058"
  sha256 arm:   "e3c02671bde4bec55c0277f0e0f958cbc20655b2945dfbd88809d9ec0ccfae78",
         intel: "4fae0d710aa366b842246922078d6a107729d1d5b70c2828c47a0aa7e575d16b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
