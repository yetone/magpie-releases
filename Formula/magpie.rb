class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6980/magpie-cli-darwin-arm64"
      sha256 "a05760238c9d03bde1bf63d76ca022137d66ab0e0379b14247838768173e09ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6980/magpie-cli-darwin-amd64"
      sha256 "f875eb2fb9a250863b5d3b0d854c9e8074c555db34d8c3c697abe0104c7104f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6980/magpie-cli-linux-arm64"
      sha256 "44ebe152c07aaccf9f81e70b7584d8bc3d2a4b32c2ede4bb6e922673646b3233"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6980/magpie-cli-linux-amd64"
      sha256 "0aa5407b38d6da03ffed908785640c6147c35b47b243185644df0af299736655"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
