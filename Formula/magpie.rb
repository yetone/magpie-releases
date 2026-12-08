class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5936/magpie-cli-darwin-arm64"
      sha256 "f2fbef7e3d4a005b20b3ae1375b541bdf1bb0df6d0e79fa77aaae12358167935"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5936/magpie-cli-darwin-amd64"
      sha256 "4670a9635b63cc94428378103059c1e6119803f836082b0f45c95e1b0d494b91"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5936/magpie-cli-linux-arm64"
      sha256 "4d47f08d740ea3940db7bbbde5c79cf86cd3c65cb42d5048fcc68a24b8defb53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5936/magpie-cli-linux-amd64"
      sha256 "86d2283a13f9640ee7088bc443f694d27e579ce0e0f954da259489c59d344c94"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
