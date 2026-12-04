class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5628/magpie-cli-darwin-arm64"
      sha256 "624092884779e21e3d9d55086daa987eb5568b2b576f4ae1ebd7ed5f722a6a8b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5628/magpie-cli-darwin-amd64"
      sha256 "e165e400598b87b2d4f8f3ed58c500f1ac0b68e2b877e411a1a61288c619318d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5628/magpie-cli-linux-arm64"
      sha256 "b475f537d910c9b2b3e6b9391a976a4d92bfd771fdc41c803860aba94e454978"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5628/magpie-cli-linux-amd64"
      sha256 "88e6e7fa014a36e1e94b32b38329ff394de4418b608e1d6bda1d3091ec37b073"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
