class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7065/magpie-cli-darwin-arm64"
      sha256 "9501a328c856fcff1eac2c0c72cd7969f7590c77053acfb99fb5afbd6c37e880"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7065/magpie-cli-darwin-amd64"
      sha256 "4e3991f6f753152e4a6436b9d9435c809bc28b89b68eab36d524b66a536be971"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7065/magpie-cli-linux-arm64"
      sha256 "4eb2e1fad2258480590f9446c2d2801a1c353412e4b8715a816fa1749384414d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7065/magpie-cli-linux-amd64"
      sha256 "a0e41070fb72b04d15f4e744c28e8cb9a014e4d75cd7660451213ddcceadb65b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
