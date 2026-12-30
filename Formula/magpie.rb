class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8088/magpie-cli-darwin-arm64"
      sha256 "c4ce98da6fd06586b2c2536a24a00c17059914776bdf12eb5d3999db64f9b279"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8088/magpie-cli-darwin-amd64"
      sha256 "3455912df1ba6b2cf12bb58c6fdfb0d00b4b8d889303bd6c7b87d611bcf1d4a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8088/magpie-cli-linux-arm64"
      sha256 "f0ed2b9cb66bebd8bab78167704aeaae4c2fb8dd38e36642f973591088b14ab8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8088/magpie-cli-linux-amd64"
      sha256 "67e7ac39dfc4bf646d4b871716f635de4f450779b50239ca337ab9f11f2a563b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
