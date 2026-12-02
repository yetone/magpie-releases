class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5372/magpie-cli-darwin-arm64"
      sha256 "6ff840dc84d4454b1add5cd324a0778b72341f7c975f1d013796873386eb40d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5372/magpie-cli-darwin-amd64"
      sha256 "8d5d887a0362df8d3b6dd5e9a007e6644ed15e659336e8d7a06db8d9b8a03d28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5372/magpie-cli-linux-arm64"
      sha256 "2eb1b27347308168454f335480cf1d8dd082c6a8fb8533b457af7ec5ee71de28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5372/magpie-cli-linux-amd64"
      sha256 "e404da029663d49e52f6cb2f5114251be927c0305acfb5058db4e52c2b4f340c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
