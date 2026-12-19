class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6765/magpie-cli-darwin-arm64"
      sha256 "c0d93dd37745daddf024dcf9d8a31ff094fe4372fd00d64e80bbd0a6cf8e595b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6765/magpie-cli-darwin-amd64"
      sha256 "31852e5e4891a561907b8e00eb014f7ed398b1e54daca64768b9499c360c7ced"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6765/magpie-cli-linux-arm64"
      sha256 "759f3252e665f00c98c835e149a78bf4a8dd5e2f5bdbda110554094863b9eda0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6765/magpie-cli-linux-amd64"
      sha256 "d8c9faf29a242ff079d7285dbda78bbf51222715f2ef2c6a2e10dc677ff81582"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
