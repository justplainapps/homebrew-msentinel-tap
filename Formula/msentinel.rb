class Msentinel < Formula
  desc "Command line tool for MediaSentinel: check Plex libraries for missing episodes"
  homepage "https://github.com/justplainapps/homebrew-msentinel-tap"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/justplainapps/homebrew-msentinel-tap/releases/download/v0.1.0/msentinel-0.1.0-macos-arm64.tar.gz"
      sha256 "957c97b55966727ae9e728129140391fc29fc606238ebccc6957ca23f4e18cea"
    end
  end

  depends_on macos: :tahoe

  def install
    bin.install "msentinel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/msentinel --version")
  end
end
