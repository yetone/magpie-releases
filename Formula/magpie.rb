class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5236/magpie-cli-darwin-arm64"
      sha256 "660307342240cfead91ad6f00d117a02f033422292134384c2ab2d005b99aca0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5236/magpie-cli-darwin-amd64"
      sha256 "b959ab101ef29e9ed0921d5738f33e3da10e40c50b33d9d38891f556ca7d0cd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5236/magpie-cli-linux-arm64"
      sha256 "c16b380c572fc323bfba7f7d94529ad274a25ebcc223cdb01f543ea136290d62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5236/magpie-cli-linux-amd64"
      sha256 "a112cd3f325935f554d9739c3a0979f825c27946261338686c4649f644b3b17d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
