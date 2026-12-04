class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5563/magpie-cli-darwin-arm64"
      sha256 "a598761dac6843e8c5cd4f1d1cf3ea9da705a5df3880151105f6dd537bee0093"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5563/magpie-cli-darwin-amd64"
      sha256 "2e07f8c17bdd25a50308f3d4262cf557112afcdad94ba5d3be23777728f9a267"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5563/magpie-cli-linux-arm64"
      sha256 "c1d5f652e978f345b8df5e2e824fb89b39d8eb445bf700ce685d7d961319e85e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5563/magpie-cli-linux-amd64"
      sha256 "376643fa9759504e799fa5f83a71d4993b4673a2ff6e0f5ac7919d74a5b55264"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
