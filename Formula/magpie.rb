class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7512/magpie-cli-darwin-arm64"
      sha256 "9fe1b68c0f94baa29bcb9001d466084466b50e89e647473cc24a5d20e0868eff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7512/magpie-cli-darwin-amd64"
      sha256 "f2fb6309b18717af9e8b7358c560d034cc58bc2b9807a931d1430c0bb9a1bf72"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7512/magpie-cli-linux-arm64"
      sha256 "9385eae417b9889873596e96b0fa34a8d9bec9a5c4c91920f6a0c4337ba62911"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7512/magpie-cli-linux-amd64"
      sha256 "4924e0a7f178d40f21edc5ed7e9d69d50e91627fba1b93000185e0ebf7a1c313"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
