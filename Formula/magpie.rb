class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6763/magpie-cli-darwin-arm64"
      sha256 "eb2630ed192239cadb7844d71321edfe608a3e9fd6e549dcf3f8b593ee211f4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6763/magpie-cli-darwin-amd64"
      sha256 "f52f2bef42bf012cf4f9b32b1bc5c3ac79eae47abe2638b0dbad86eea4408ae6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6763/magpie-cli-linux-arm64"
      sha256 "a4b9afeba0cfaee00fa5fb971b96e304f37c1cfe95ca8e0280a0af94f38d0f7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6763/magpie-cli-linux-amd64"
      sha256 "b59bf1c4b6d94fe0bcf0d704cc5ae1496492a505a10e0fbf16f18ffab6c3350e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
