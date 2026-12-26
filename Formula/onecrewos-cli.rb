class OnecrewosCli < Formula
  desc "Keep every coding agent and repository on track"
  homepage "https://onecrewos.com"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.4/onecrewos-cli-0.1.4-darwin-arm64.tar.gz"
      sha256 "e8526feb28cc0e51580e732fba8518200ed85948b15ae01f31e7810deb637447"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.4/onecrewos-cli-0.1.4-darwin-x64.tar.gz"
      sha256 "b8f77b012b1b3fcf5755284f6c985d0581f8fa122505324acdcf796f293f2429"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.4/onecrewos-cli-0.1.4-linux-arm64.tar.gz"
      sha256 "e6c0696357bc394155c11e49ff049f6fd9ee1dee01b82eff2ca33c74d2e9f4fb"
    end
    on_intel do
      url "https://github.com/RAAIN-Tech-Pvt-Ltd/one-crew-os/releases/download/v0.1.4/onecrewos-cli-0.1.4-linux-x64.tar.gz"
      sha256 "cd7a2dffbf70df117a7f623d32a947822e5fb7d52ec87955b26f34664df00ab5"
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
