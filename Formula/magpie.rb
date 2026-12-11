class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6164/magpie-cli-darwin-arm64"
      sha256 "cf2e774fdc3c8a3661ab90c23762659f5f44e96d4b6ce5410163bcd25743d8e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6164/magpie-cli-darwin-amd64"
      sha256 "37f427a96c3ce76d25fcb420f6f336497c95a1284fdffbe49b7e6edc8dd01638"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6164/magpie-cli-linux-arm64"
      sha256 "1024c6311e58ecab47b757ec7404147cb72a2d4d8d6e1e3372b271837d68e413"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6164/magpie-cli-linux-amd64"
      sha256 "fe3ee3bd0fd45c7948aaf66d4138fd9359be6d8c451585aed72749aca648b4a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
