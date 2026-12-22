class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7063/magpie-cli-darwin-arm64"
      sha256 "667bf804484d738e998ebbba61eb58398031b1eafbbaf5a94bd94f7a57da3beb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7063/magpie-cli-darwin-amd64"
      sha256 "63d616d85de460540622bdaadc7d2b0ebefcb5da6ee7cd3c60163b7bc335d7be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7063/magpie-cli-linux-arm64"
      sha256 "d5513043743bac84f5db9eca15a859efe98e79ec0b84427a5bdc5bc82fe001f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7063/magpie-cli-linux-amd64"
      sha256 "31069d9db9403254a569f9992d6e1f7424c1210446999db937dae5ebe4397e83"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
