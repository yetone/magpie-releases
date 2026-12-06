class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5816/magpie-cli-darwin-arm64"
      sha256 "f82f90afe5531942279b68b6de882e4d6dc7dabf22e215727dfa05dd513ba60b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5816/magpie-cli-darwin-amd64"
      sha256 "efd80445570c8f2a72e800358f9669daed82c22b3d1c8df398fd2946bf18ff64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5816/magpie-cli-linux-arm64"
      sha256 "dcfcb90a65ec29be0eb7c0d39947d28e1cb76cd5635649d79a40c679f9ef1ed7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5816/magpie-cli-linux-amd64"
      sha256 "7e6536469e39c29684bda4c7febcde1bc64e0ab492c5ede20a7dafbada296412"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
