class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5506/magpie-cli-darwin-arm64"
      sha256 "a80d995e4d41a4331efab358603634b129eab5d723b8b66a76051e1d755ebdfd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5506/magpie-cli-darwin-amd64"
      sha256 "bf3f1423e273cd1f9ed733edc9bdba157eaed20ed9174cc85d675c8519b3a57d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5506/magpie-cli-linux-arm64"
      sha256 "d7e5df3925397bcdf113c6cfd99054753b2f3e0d0e0f3d766c29cd4a9456a840"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5506/magpie-cli-linux-amd64"
      sha256 "548101b36c9698309ed1dfdf099988f8d7b0c7acbd359c16765fd8ad0bc0a5b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
