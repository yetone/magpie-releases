class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6634/magpie-cli-darwin-arm64"
      sha256 "ce0af2a6355994116bbb0db9312c8a237bb07888f0b89da75dd0b1d60bc57061"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6634/magpie-cli-darwin-amd64"
      sha256 "380a008e6a0dd3867d4248844c88da7d44ba44c1d364ba1f2633c485ad27aa6c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6634/magpie-cli-linux-arm64"
      sha256 "4f71a3a0b687bba98e3884a0315c6f608443c4497d9549c6664bd408aaf4f246"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6634/magpie-cli-linux-amd64"
      sha256 "d42edf0b505e7b2b08d50088f395ffca48d0e353a79740563fbf8a9607f89561"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
