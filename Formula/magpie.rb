class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6459/magpie-cli-darwin-arm64"
      sha256 "940570350c63206cfbe37e8c9983094e6a74da8b20a9520efba8329765797fb3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6459/magpie-cli-darwin-amd64"
      sha256 "92d3a932a3ad01d6957fffe9d4562a499f64993b61fbc717e1144c6ec09b434f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6459/magpie-cli-linux-arm64"
      sha256 "ace0bf097edc811193208bd8b310121ae73d2242e9d17adb23900bc906e62bc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6459/magpie-cli-linux-amd64"
      sha256 "5c85e6962aebf0205e210caa773aafcf6353d587f78daa1aa621e50c2ace9e89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
