cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6751"
  sha256 arm:   "d86ed1f81220b9e6536ab29be55650783a61531bbbbd10841fc84ede36720b01",
         intel: "f17e31180bb6bf16c95fc34526b9d26c62184b716c245aa56705e2b5e7667f97"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
