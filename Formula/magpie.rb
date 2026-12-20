class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6974/magpie-cli-darwin-arm64"
      sha256 "38c6fe496e12de07a0ca08d156b0fa720e37312bb8fd7119bbe101f2168cd5da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6974/magpie-cli-darwin-amd64"
      sha256 "cd01f02e892f40bfafdeaff2777484ea6bc9f713473904e6588c61995bba869b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6974/magpie-cli-linux-arm64"
      sha256 "cee69a892b74a515ac70a9cb91cd9defa24dc26b0dcca8b7e362a6ecc9ff5aca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6974/magpie-cli-linux-amd64"
      sha256 "67dea1d80d30f0aaf3ec7c3a83e895fb10bcc0d0a4247ae0ef1a11cdc51b3bf8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
