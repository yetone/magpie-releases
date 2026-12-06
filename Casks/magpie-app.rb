cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5855"
  sha256 arm:   "fd5c698ab99a7e66783ea274e860b2e07982b07add06bf22f4d637347990c37c",
         intel: "3e2908d4df47cf31fdeed4f5aa485095d3931852a0da3ee577c46d39c2cbbeaf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
