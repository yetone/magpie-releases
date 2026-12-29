class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7984/magpie-cli-darwin-arm64"
      sha256 "385ccaaf81e5520cb93bc71b01b22716569cc999a104560b4f38645894305eb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7984/magpie-cli-darwin-amd64"
      sha256 "38ae774dea1b9d916fd1faeda0309923edbcff6357414a32a8b78f8922aaafe4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7984/magpie-cli-linux-arm64"
      sha256 "d8bea97472820e66cb37fef162229f51c0004f188f1ee9e98b80811026c88fc7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7984/magpie-cli-linux-amd64"
      sha256 "b2e5afbf8f4aaf596efaf5a178e28ba2b5ce692ad4dea90583edcb6dcc59ac23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
