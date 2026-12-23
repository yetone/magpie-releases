class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7231/magpie-cli-darwin-arm64"
      sha256 "c78e51f462a137ac4916a607995494dbfdb088a5327a5e619ce627b002943c4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7231/magpie-cli-darwin-amd64"
      sha256 "84bc62c9c62e8dc862b798f057d9d768931c5eee571d958be6f2504382d7b73a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7231/magpie-cli-linux-arm64"
      sha256 "99a18c360a700b73117e122161e30eff26dbba901341cdee0df491010d760d42"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7231/magpie-cli-linux-amd64"
      sha256 "ffe898d1d226a799fbf4ad15166324cfb12067ddbad31fa8b27d28808cbb00f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
