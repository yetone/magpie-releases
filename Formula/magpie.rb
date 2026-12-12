class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6330/magpie-cli-darwin-arm64"
      sha256 "8f447696659187928af3fcc2abac773b0008bda04f6bc14b3e864777c00de36c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6330/magpie-cli-darwin-amd64"
      sha256 "d10ff4ac90bcbe10c7dc90dd46451f50e4af0847351d6dc0b7898abae00b5827"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6330/magpie-cli-linux-arm64"
      sha256 "d711824c324b479f7739ad762e7802c2caf14b84a11c2f5ef175f21a654969e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6330/magpie-cli-linux-amd64"
      sha256 "280af608e089b98c5148bf16fa28313123176caf50e25cb17a129497fb5812ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
