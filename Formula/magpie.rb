class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6913/magpie-cli-darwin-arm64"
      sha256 "3d11111f158f5cc61aafa71e944fa6b42dec441e129df1663d6cd8f2adb25df6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6913/magpie-cli-darwin-amd64"
      sha256 "7ab2299a8820fc0d5b3900d33b82c3137fad0eb199b1ce11ec84f8b1edc6b548"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6913/magpie-cli-linux-arm64"
      sha256 "f575904e8bd13d4c59dc88053b59f8304cd12687b82d944cc729d0f428465abb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6913/magpie-cli-linux-amd64"
      sha256 "6fd6a9127f81e68eed82a480ccc088a1410e365049f6173feaa98e43ad9420af"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
