class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5347/magpie-cli-darwin-arm64"
      sha256 "1b91e7b5c511c96685c7804d1da7fda7c268b2310731cfa8ea675991567f3bd8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5347/magpie-cli-darwin-amd64"
      sha256 "239c87cda6df1accdbc0b5ced8eb7ede4d03958fdf6a7367424a35d406c39b7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5347/magpie-cli-linux-arm64"
      sha256 "cf48ccedb924ae902bd5f62aa9ddbf5324e8e80b50da099e8e94fd0c4cb39215"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5347/magpie-cli-linux-amd64"
      sha256 "b7a63759a476ef4b803022b584cb89fdc28a2784a74a3b3acee43a0f8ecb7386"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
