class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5914/magpie-cli-darwin-arm64"
      sha256 "584a38d4767d3180373221b45358bca1b66283b1c9039ddeb36339d095d1732e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5914/magpie-cli-darwin-amd64"
      sha256 "b0834750d60b4fb2f2e52b28e257e28c0ea4c540ae2494102432a234f55414af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5914/magpie-cli-linux-arm64"
      sha256 "650f415c051e5207e3f59c9d173309a759b9bff9a340d1c6da94df3d233caec0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5914/magpie-cli-linux-amd64"
      sha256 "6f37691dbfdcecb5acbe2bc13547d05a249348407435915d0ff5cfc1d0e99fad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
