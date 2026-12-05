class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5743/magpie-cli-darwin-arm64"
      sha256 "b35ea9be1aa46349897c0baae61719b1dbb62ad38603cb37b7b10ade6fa67229"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5743/magpie-cli-darwin-amd64"
      sha256 "8ccf3ec63ea5c96b8cf74f3f56d28aed9d859de3ea05837bdb1d98d296c5b2db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5743/magpie-cli-linux-arm64"
      sha256 "4108011cc4ab05f1c8899976b71c63d02e7be641cebe7e5e23c810f0ce77733b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5743/magpie-cli-linux-amd64"
      sha256 "7c8fb96f8e5b796f1b01efe7d4ef8fa2cc30869b8d3642547d344e9cd967f6e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
