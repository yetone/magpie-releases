class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6852/magpie-cli-darwin-arm64"
      sha256 "40d9513985a0b57573b656c14adc388fdc72621ac6005eca5b7a083b570062e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6852/magpie-cli-darwin-amd64"
      sha256 "c6aa3f5a30de690f32ac53bfcaaf3cc02cecc7e026fbc1944360dc5466de4542"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6852/magpie-cli-linux-arm64"
      sha256 "bbe43dc39f25021187c6ba6636694288945f1cc8b98e632703323ab22ba0807e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6852/magpie-cli-linux-amd64"
      sha256 "a9478b6c5ba92e9f2e1a64c16da3eaa462b5a3f2d855617d72441baa67fa95d6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
