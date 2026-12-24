class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7524/magpie-cli-darwin-arm64"
      sha256 "61675283936980ef40818cddc6a81bf718e7e54321250ac4837f1e2bcc8b116b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7524/magpie-cli-darwin-amd64"
      sha256 "51f753fac7760cd79168d9e76d3f936c7f860406d51c963ff98a021521863a4c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7524/magpie-cli-linux-arm64"
      sha256 "7b48bd0e6107aabc97f6f1508ccef7e690911dd4ffa282fb1285274ef4a857d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7524/magpie-cli-linux-amd64"
      sha256 "4ab73d578714966cf06572f51cbe8fc4650ffe8c257efb230f10cac60564fdd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
