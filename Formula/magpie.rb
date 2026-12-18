class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6686/magpie-cli-darwin-arm64"
      sha256 "7438c25862c39aad219710fa86c4d2d478d6e952029c99c576353056c8784dfe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6686/magpie-cli-darwin-amd64"
      sha256 "cdd2646700e4a807af3230f2fd7ea2fe94f865275e038ead3f810001e2999cdc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6686/magpie-cli-linux-arm64"
      sha256 "7a1b9a5a8e50c7ba794734398442c8fee583949060376c52a10d675b5a0b9172"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6686/magpie-cli-linux-amd64"
      sha256 "def64023710058baab5dabc0458f50d63720a1a5c0ede207a0de325b086c1110"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
