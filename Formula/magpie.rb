class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7385/magpie-cli-darwin-arm64"
      sha256 "2fb02bcec1fcd07b2584c635a3ec2879538d8ebb4ef637ee023986d7d3da2a34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7385/magpie-cli-darwin-amd64"
      sha256 "b1e8e09c7066fe445a519b8f17ecac3af5671f808d3a6ba24c9c604b127f0180"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7385/magpie-cli-linux-arm64"
      sha256 "b005fdca54f138754cc23ffed03eccdee348792cec5343321da127162413183b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7385/magpie-cli-linux-amd64"
      sha256 "f0fdd161706a413c345fea7256168a17e428e06d2b73dced7faf6d2c6e6e3a96"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
