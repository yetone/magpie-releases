class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8159/magpie-cli-darwin-arm64"
      sha256 "a138047a5e99a6fde2fd9fc152c6fbbcc77e94357f390fce36bb2e67b69819ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8159/magpie-cli-darwin-amd64"
      sha256 "d482ef710bbb1f666fa0e4e6c2391588d964193d59748d795756bf271093d9d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8159/magpie-cli-linux-arm64"
      sha256 "bd9466f8805f3ef9c7f0ebf7c1042f2dd1bb9125c665ca455c68771394571f5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8159/magpie-cli-linux-amd64"
      sha256 "a64180d63a572cd4f1da65afd85cd06f99c3aec61cceb75d5209b00e6b70f124"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
