class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7295/magpie-cli-darwin-arm64"
      sha256 "31918b809b57fb333428f8e6846093840430054a4aec0b970f3cf704ff26412e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7295/magpie-cli-darwin-amd64"
      sha256 "7743479589609c99c1e2ec62ea1ad43e87e6252c86345c98da1b25d946aeba36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7295/magpie-cli-linux-arm64"
      sha256 "03d3af882d82a178f4b8837eb190f3b9e9f6d6d902a60205505330073c762b66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7295/magpie-cli-linux-amd64"
      sha256 "564437e461004dd8fccdf0e8eb3dd9df98228b55590081a72ad2adc878f12e72"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
