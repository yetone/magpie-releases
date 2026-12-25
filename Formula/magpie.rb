class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7653/magpie-cli-darwin-arm64"
      sha256 "8483297c67d15af20bb1d037102286df8b4784f28fedb74dab1809dd8f095ab2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7653/magpie-cli-darwin-amd64"
      sha256 "724fa94bbe0620f347cd7a9b193d070cace74b6e4429d1c421313dd21de377e4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7653/magpie-cli-linux-arm64"
      sha256 "413f8152cc50f81a81e0e7b948e644d7b07d436e6a05b2c9b5a205d5d1f4b838"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7653/magpie-cli-linux-amd64"
      sha256 "7f89dca8e4126e748a40f7a2fff3f60257bbf634a4d5698eb54390efdd6fdffa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
