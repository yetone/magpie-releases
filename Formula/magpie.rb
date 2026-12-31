class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8114/magpie-cli-darwin-arm64"
      sha256 "e3182bb65e53c809fe34f70999e087a45e0c6ed5c10411b550c7b73c8e642706"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8114/magpie-cli-darwin-amd64"
      sha256 "5ecbefbde27186f80b24ebf865f523656b9e14d8e664b169f7afc3d288435cfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8114/magpie-cli-linux-arm64"
      sha256 "5aedf86dae4dceef7506943010b98e408747691e06ba9cfdb88d49d02a586da8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8114/magpie-cli-linux-amd64"
      sha256 "9ac150fd337631ab71eee4ec6da46879944815c4c4bee01b12abcef9614f6531"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
