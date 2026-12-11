cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6230"
  sha256 arm:   "d7492d898e158cbfd39fb2a42e89cb799f6620b3e29f88919381207dffcdf4ec",
         intel: "ee235d3917dea3c766dbc7acec30989a2cd440559614bf098ca186c96eee3913"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
