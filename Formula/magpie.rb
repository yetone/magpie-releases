class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8029/magpie-cli-darwin-arm64"
      sha256 "e292401e3ced66e334241ed8ae9f31b8557860adc54c34b9de1062ace5da9932"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8029/magpie-cli-darwin-amd64"
      sha256 "a0cc1bf5c1684e8de14855ec6d390678049fdcfa0d0aa4e0c63f4f1ffae98c16"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8029/magpie-cli-linux-arm64"
      sha256 "6a80faf8a0b3dd6018aa7f2df2aa1c14ea11b846dd63d7d6d462f299ddc5edb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8029/magpie-cli-linux-amd64"
      sha256 "662c546d16e040232f8efe2f198460320c4d2dbda53e6c247c41864f50173362"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
