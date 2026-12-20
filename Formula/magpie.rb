class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6984/magpie-cli-darwin-arm64"
      sha256 "1db8591adc49e4c8430dddf75a9e795ab257cbc0883ece9b18bdb39b9636c5d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6984/magpie-cli-darwin-amd64"
      sha256 "f503ed759b258d57dbcf375901a3db082f887620ec678522a5a2dd5afcc797bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6984/magpie-cli-linux-arm64"
      sha256 "bb4d9607370f70b12389332ac5ac1e4a119c350f7faaec192ea7c3ac497c7253"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6984/magpie-cli-linux-amd64"
      sha256 "c5c7da1c005ccd8db58aa06aa498c3ab6582c416ea49dc80d40b9822bbb43a64"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
