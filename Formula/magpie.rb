class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8118/magpie-cli-darwin-arm64"
      sha256 "ac2fd41a5a9b7c4d6d3e95e5cdd6b7367c5f4833cfd180b4ac4c315c41d912ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8118/magpie-cli-darwin-amd64"
      sha256 "dbf9182175553f2f6f4d982d9373b3dbea7f9ab71a0706a86f7861a371cdad6d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8118/magpie-cli-linux-arm64"
      sha256 "f67238110467640f7686875e3482f5b1744502bcfb6f08ebe608b9e1e38d4120"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8118/magpie-cli-linux-amd64"
      sha256 "379f970bc86d27cd867852c5f7daa48e8be04071b00a2f8fe3e3e238d84432fe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
