class OnecrewosCli < Formula
  desc "Keep every coding agent and repository on track"
  homepage "https://onecrewos.com"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.1/onecrew-0.1.1-darwin-arm64.tar.gz"
      sha256 "69522a749cf54a1f75a8b3a1cf8bdbfb400a6651a1c8b450adee57794d08db26"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.1/onecrew-0.1.1-darwin-x64.tar.gz"
      sha256 "d0fefce4260b28420f255f93c0cd81811c072fca7d3f98f078ea6db61162bb8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.1/onecrew-0.1.1-linux-arm64.tar.gz"
      sha256 "5e04b96a01fd1bbffe212bdc1c0e6606b372ee8670e7538c08c5f7052a628cc7"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.1/onecrew-0.1.1-linux-x64.tar.gz"
      sha256 "f2b02f566b5aabc01236632cb37fbab792a5e33e3d6fb0a3059611d2f6744c39"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/onecrew"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onecrew --version")
  end
end
