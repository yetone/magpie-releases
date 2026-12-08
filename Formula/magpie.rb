class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5943/magpie-cli-darwin-arm64"
      sha256 "8e72762cc7fe98e7fbd4e02f0b70815ca156c188ea051731b18a134129663fc4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5943/magpie-cli-darwin-amd64"
      sha256 "a64fcf45f0eb80b280071f97f897a1d3fe426b86e083e5202b0594a910af4eed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5943/magpie-cli-linux-arm64"
      sha256 "9b5cf1bb335c8477ca8aa0378cc2165863e86538a67e5c22a298ffca9b665eb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5943/magpie-cli-linux-amd64"
      sha256 "24716a611b85ab8cda7fba533b59708cb7d07be1a29fdffe492a40ac88f935d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
