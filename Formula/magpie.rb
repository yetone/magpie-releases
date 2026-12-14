class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6462/magpie-cli-darwin-arm64"
      sha256 "e981a380e523377eb8fc42227f0fce8553c27658f13b5958b15b9adf5e181c0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6462/magpie-cli-darwin-amd64"
      sha256 "1dae5e2796ae2fe3375ce0b29bbe54dced31b1eb80f74e6b80a09c64e9baba4e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6462/magpie-cli-linux-arm64"
      sha256 "f8c3c8a9fd21185ee9696b6ef49577df796cdef1e4b9e9784d724547a81912e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6462/magpie-cli-linux-amd64"
      sha256 "b670e0e983d0cc4a9769055c7b23d9eb7ac40b24b3c0b8e87edea39096f6a91c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
