class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6870/magpie-cli-darwin-arm64"
      sha256 "334f4ed01963f866baf769ee6876b283ebe5c589ec6a7e6cf491585c1e2d83bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6870/magpie-cli-darwin-amd64"
      sha256 "0623fdafe7dd013346e4cbfebf042dace9d3ada218c9d953a2027a768d637275"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6870/magpie-cli-linux-arm64"
      sha256 "8c1fbb46a24677872040a27d5d6ecae4e236cd291cc0d112643377cd7deefb83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6870/magpie-cli-linux-amd64"
      sha256 "7d32e5db07541030aa6ffe5236a2ef87814468096630e1a8f4dd7180c7fd584b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
