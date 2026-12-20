class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6956/magpie-cli-darwin-arm64"
      sha256 "b13e3a54f0ec1da5deb0e3730ae5df1ef395bfdfd87620b14c4a0160cdbc92ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6956/magpie-cli-darwin-amd64"
      sha256 "22d0d46ad5642594048ba601a70b5ec1b8711a29a0d26b4fc8dcc7718110f27c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6956/magpie-cli-linux-arm64"
      sha256 "b726210c5dcc750598c25d2026fe6141dcfdea012c9cd64a0334c1d0fe710d55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6956/magpie-cli-linux-amd64"
      sha256 "ad0f4fd0e0603af3cad3c902d17e89e7a5d3f91cbbfaaf704603b8da57ed15a2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
