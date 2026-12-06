class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5828/magpie-cli-darwin-arm64"
      sha256 "c6895b033d26976ba4c3fb40fb0dc712b3efa01ae5b65b36494d3af953f48fed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5828/magpie-cli-darwin-amd64"
      sha256 "5821b88a17eeaa29145e2966799bef4ce6b229b8b4edf8cf44e08a033e12d8ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5828/magpie-cli-linux-arm64"
      sha256 "e4c77870c82d55a03f9fa202abc402dbf0d3cfa080ff3d5d3f4dd5afd11d6091"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5828/magpie-cli-linux-amd64"
      sha256 "6475c732ce73f4de8dff8e399da3012af9d0705bfd3d9031d153fe576e307463"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
