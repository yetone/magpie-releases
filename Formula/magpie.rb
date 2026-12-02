class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5332/magpie-cli-darwin-arm64"
      sha256 "a9b5a42e2d79e5b2b5cb9d748e99e86642755f84e6531f72cec98fcba50d844e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5332/magpie-cli-darwin-amd64"
      sha256 "4a22af6ef90fe2bb1c1ed93ecce91d356846765da2063524484d37f72543804f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5332/magpie-cli-linux-arm64"
      sha256 "50b19c323a439327d32d23b5b5302c646e55f9cf312ae049cfa57c55cea4363f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5332/magpie-cli-linux-amd64"
      sha256 "48f66e065d0e48ea28e5f58e6d180d1b677e9ee24ed2082e10f5f38674ac8e62"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
