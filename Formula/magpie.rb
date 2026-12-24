class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7487/magpie-cli-darwin-arm64"
      sha256 "d032af985288419fb8ad127698e785f6c0caa3766d299036c7424aa0b2b7bdc9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7487/magpie-cli-darwin-amd64"
      sha256 "e7ba896000896f39b8d3d8ab9c8ce2da1e37a49d73dd7b34e0a46d9e3cc8d92d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7487/magpie-cli-linux-arm64"
      sha256 "e62f4ea3fff17088834030d264d7bd9e161a6e49492f3b8b126cff7435d87b61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7487/magpie-cli-linux-amd64"
      sha256 "31fccc89a61c98a28dae586a7d76c901dcc87108220929712c07f415b4899819"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
