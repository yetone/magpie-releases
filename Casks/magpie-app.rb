cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8184"
  sha256 arm:   "15d8584855529d2100df6615d4e3eb353eadd32ef05550e277ce260f84819240",
         intel: "68d4c60f57efff92603b8af1fc3b177d078247d7e577f620dca97c464fe813d1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
