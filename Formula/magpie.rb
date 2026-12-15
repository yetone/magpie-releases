class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6600/magpie-cli-darwin-arm64"
      sha256 "4ff813b1513e7ea76ae888244119b8ff8dcac69a9574318e1f4441d6120b96a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6600/magpie-cli-darwin-amd64"
      sha256 "92f3029fc1a7d0a02a03d01f08afd4e2c6395e42d464bb8e32b5583cb2d568c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6600/magpie-cli-linux-arm64"
      sha256 "a0236ae2f0e367849c1be67ac19129a6bc2a61ed982bacfdcdf67dd3cfa69d53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6600/magpie-cli-linux-amd64"
      sha256 "8d180ad645ec38e5351a57093c180a64282ec9f8a38511fbbd16df5249364015"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
