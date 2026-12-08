class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5944/magpie-cli-darwin-arm64"
      sha256 "35a1fef6ebe70e177ad04569377e66e54e9264d95a8bdf38c7d9671c82701e89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5944/magpie-cli-darwin-amd64"
      sha256 "6a1e3ee47e12475692996004d55cef6ca79273b3f834baf98efa8cbe320d7934"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5944/magpie-cli-linux-arm64"
      sha256 "cf8a2d1abf4c328289788beec56047c3e30f147eafcbd825f61f45ea9d58d4a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5944/magpie-cli-linux-amd64"
      sha256 "2f5c5dc960af7059271c842f8f60d272b97e399ce699be976498260bbc2d0e7b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
