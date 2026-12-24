class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7317/magpie-cli-darwin-arm64"
      sha256 "4ae83585265e46617e71ad5d63fc70c79a42a2cb0e6b8e5ddfc1ecffb9312a27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7317/magpie-cli-darwin-amd64"
      sha256 "347a2b784dbda86d85ebbfd18d9be128362f1076b0ad9d185be9e7ea41229546"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7317/magpie-cli-linux-arm64"
      sha256 "16af1dec6384dc5df38f7b2621c41f0088a98cb18b786bab4e46e3eb1601868c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7317/magpie-cli-linux-amd64"
      sha256 "1c2bffcc8a048a25e49a90b7e5ed51d5d0d288d792a4405e669683bdd2ed8cae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
