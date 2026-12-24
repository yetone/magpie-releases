class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7424/magpie-cli-darwin-arm64"
      sha256 "d71181abdb15a0f75f5fc44e79779385dff4fd19a657fbf565201047d1c9ce76"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7424/magpie-cli-darwin-amd64"
      sha256 "23af421bb01a4ec06631b253dd89ff6c82f4dc840daa7911b09cb8f4b089e1eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7424/magpie-cli-linux-arm64"
      sha256 "1eee185724f0a17358a4919169b9a7caab50c6c3ad03842bbb070be13b3144b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7424/magpie-cli-linux-amd64"
      sha256 "e3e8a313ee0e7af527d334d699b44969839f32ab97be8055f444cdec5bacb401"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
