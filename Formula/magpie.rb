class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6275/magpie-cli-darwin-arm64"
      sha256 "c4b1891a6dc8197de66b57221aab6b84f72a1c0ab94328f556593faa51809e72"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6275/magpie-cli-darwin-amd64"
      sha256 "3d68a00a66d9ccb56e285fa9ba67e310330ed01141743b46c44616b4943c9f48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6275/magpie-cli-linux-arm64"
      sha256 "a6a5124ff8b1ff6f2b973a4d93ef47ee03b9596c7f648352a92de344373abd89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6275/magpie-cli-linux-amd64"
      sha256 "a3b32979760698beed5a44e0617f167fd15e1f1ec60538a7d64fff5759cb3565"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
