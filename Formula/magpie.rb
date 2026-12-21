class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7020/magpie-cli-darwin-arm64"
      sha256 "43d6199a8b5a97b637f86b72a7f886a42f61a3ffd7607aad5cbeb5ab3056e32b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7020/magpie-cli-darwin-amd64"
      sha256 "db23262e1dcd5662d7f5d96edef716e7eb2b549586396b1d79fd14525f015d08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7020/magpie-cli-linux-arm64"
      sha256 "98689821f1c9217ec803980cfaacb758a5bac80c728facf1413a2f59736efcfe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7020/magpie-cli-linux-amd64"
      sha256 "9d5d1cca5c557a34743b6b438a5da8d20e895b0fb38d101778da99f28fe2b94b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
