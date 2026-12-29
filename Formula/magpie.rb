class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8034/magpie-cli-darwin-arm64"
      sha256 "470bd3442adb42cc0eaffd6a732b385a76fe9e9de940ffb3dabea87b0c167bb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8034/magpie-cli-darwin-amd64"
      sha256 "52b3a4cb043af372f2d93531c6930d92d04bd417eddfcf3c80b57971918b9415"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8034/magpie-cli-linux-arm64"
      sha256 "ea92b227fd53c10a2501fac9432b52326818c4f5fba329207d655337084ecfe2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8034/magpie-cli-linux-amd64"
      sha256 "84b369ead799654778b8bbb1a0dff350a5b1fffe5064dfd2ac36439a03c4e0b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
