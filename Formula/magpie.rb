class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7678/magpie-cli-darwin-arm64"
      sha256 "d4049d30def2d83b9735f255ec372be2646f60bec644eda6b0a989aa82db8d62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7678/magpie-cli-darwin-amd64"
      sha256 "a0449fc6c9eac48f00c88b49a1f6a0092f8fb94d77b0a0d9f6b88903b25275a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7678/magpie-cli-linux-arm64"
      sha256 "c4615b345701a3efd370ffb8ffbd53e92d34855007fc6d4d9548b84fbb31fdbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7678/magpie-cli-linux-amd64"
      sha256 "28748f7009c7a69a130abad92d41fd608f14eb60781b20d1dd0994f9747667c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
