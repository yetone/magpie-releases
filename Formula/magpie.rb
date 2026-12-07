class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5881/magpie-cli-darwin-arm64"
      sha256 "af42eb25c2598d41a1c834b68861ec7503f22fead97555c68ca15b123c4f136f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5881/magpie-cli-darwin-amd64"
      sha256 "db60d19ed0e93bfb579b8df364974b83a56647a57b0857e288cb6e1f8ea3b7fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5881/magpie-cli-linux-arm64"
      sha256 "faa05d3e838012b12bcb9835eedd1c84211e11058c3d4b10250c1e43508c71fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5881/magpie-cli-linux-amd64"
      sha256 "8aa2ac3026796639f0529d6e17d4470b19603fb2384c10829c5cf2b834aad377"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
