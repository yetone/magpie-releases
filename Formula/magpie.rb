class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7977/magpie-cli-darwin-arm64"
      sha256 "ef163435ed88a59ebd47714db09bd02466fdc2235d6f1962be1f27499fb70545"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7977/magpie-cli-darwin-amd64"
      sha256 "4a6850104cb95dfa374def6e7646d510699bd7a2aa93bf8c3eab9bf240c131c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7977/magpie-cli-linux-arm64"
      sha256 "36f6e454cd000188689bdbd667a0ce9c16da0626bab74ac3eed73278e9141d19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7977/magpie-cli-linux-amd64"
      sha256 "05796ae371eb94849777ad04119522031d2c607eb36d173eae1d5eaece87e84a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
