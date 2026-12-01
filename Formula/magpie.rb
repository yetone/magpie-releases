class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5286/magpie-cli-darwin-arm64"
      sha256 "c1d026d73328984549985952d3288973a7a650b951d53b436c9b9e010739ea34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5286/magpie-cli-darwin-amd64"
      sha256 "d9cf55c916fd0efa593b943fb53cdb9a3a0793b44bec346b0ff90b8fd25c75b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5286/magpie-cli-linux-arm64"
      sha256 "fe6e07c728d23d31ddf36066dc43d9e639a04cd8f66acb8b648265f4edbe170b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5286/magpie-cli-linux-amd64"
      sha256 "a0b3eb7be035b66fbca4ffc55edc950665f88e19c3327ce8ba327eefdae119eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
