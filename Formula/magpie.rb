class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7803/magpie-cli-darwin-arm64"
      sha256 "d0528736702c211cd2c4c97439fcb3634311775f5b789d3e4eee9d4546c8ae4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7803/magpie-cli-darwin-amd64"
      sha256 "94fe7c80ee36e5e7f003d86934a194c1ad7a2593153f8bd74a78d98d1ea7a5fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7803/magpie-cli-linux-arm64"
      sha256 "4d04f58847c4cc75e3a0d8fac9d26aad68da9e4e5171b2fbf67c0cfc946a4fc9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7803/magpie-cli-linux-amd64"
      sha256 "8212dfb7fb2c180c6d9cb30ddde274794d87db195c4b3d3ca3a7b9072d90ca59"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
