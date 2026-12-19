class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6726/magpie-cli-darwin-arm64"
      sha256 "6528585729278fa38e0e0bb8e75e88c9884e3d4abbebb9fcbbdf3c5ef41cf722"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6726/magpie-cli-darwin-amd64"
      sha256 "ba2bef0ecdfc3cb6d2506234bf3a87172ccadc8381fea63ac5e40025d72ec8cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6726/magpie-cli-linux-arm64"
      sha256 "dbe9791ef7a40240ababc7e64fc25052611fe16d3f9850a66e1f88f19bd7454f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6726/magpie-cli-linux-amd64"
      sha256 "2d3e7a5b97d1ac863e04c6497b1836d1465ebc494de2a1bab1c6a8811c9c0e65"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
