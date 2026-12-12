class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6319/magpie-cli-darwin-arm64"
      sha256 "c7fa7ce97f7ab80e2dc8a68a6c844f5905b5599eab8233cb1d2fe8d731cd59a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6319/magpie-cli-darwin-amd64"
      sha256 "9b1408e54a8d592a4d4f483db8793b42c414cbd5583c155048ab3861b08b3b37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6319/magpie-cli-linux-arm64"
      sha256 "59bef99aae4fbda740a2f45a521b547fec203daccc48bc8f688327ef68b41733"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6319/magpie-cli-linux-amd64"
      sha256 "11ae98542f749ddccd60bcae6e75fb86caaf0f5d9e83c6859ac97df82080825b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
