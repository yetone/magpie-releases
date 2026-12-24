cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7358"
  sha256 arm:   "2b35f970d30700e2f9189be7cd09ae0128dfb08538c10904b90d4d8e7634f40d",
         intel: "4b423cb3a12fd974977315fd0eefdc1334d9f818b6f838db3b2b664e533a9d43"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
