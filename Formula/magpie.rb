class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7037/magpie-cli-darwin-arm64"
      sha256 "fd55961a05df730adfc93edf4dddb31796087f2068165240bd195995fc024a55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7037/magpie-cli-darwin-amd64"
      sha256 "d7820538429a5ba8685792fba890344e1c4609a044fd8c77c02f7e28c0aed650"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7037/magpie-cli-linux-arm64"
      sha256 "5dcea29808c7c7b0f309a8c30e10b9274613999397e9215cb84bae9e6781019c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7037/magpie-cli-linux-amd64"
      sha256 "1e5c0dc0e5de4222d6556eaca25db5d040006cf49a45660b73eca60e49d77603"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
