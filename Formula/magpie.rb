class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7877/magpie-cli-darwin-arm64"
      sha256 "ff61bdbb7fbba381f233b9b754ac800b895c8706187f53fe120815879e9a1c67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7877/magpie-cli-darwin-amd64"
      sha256 "5a5a9e9b4d5344670a62029527e1e16b83fb6e927ac81293025cea1d70fe9389"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7877/magpie-cli-linux-arm64"
      sha256 "6872080a882776c2647ce76c2bb0c9241a5ca23820125bc7e233c876c4294c02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7877/magpie-cli-linux-amd64"
      sha256 "cc2771a17b10497ccb586a3c4f3658c0ef83f85bb9b22289c689b5a18dbaaa5e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
