class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5243/magpie-cli-darwin-arm64"
      sha256 "27f7a1d57dd153ae094f1d82ae92a19c981cfa4a1d618b44239583fbe1ebd158"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5243/magpie-cli-darwin-amd64"
      sha256 "c6f62321314225e92a4e7d44d68d178584e167e6100a9dba3db3bdca1fcffe01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5243/magpie-cli-linux-arm64"
      sha256 "b65bfcbfcd0c7820b0d726142cee5942c915df33c826de13566d34380c76af00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5243/magpie-cli-linux-amd64"
      sha256 "26a2b24381caeb4b4dd22df148f85216370a3e842c0fbc79c81098819ed3e771"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
