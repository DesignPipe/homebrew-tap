class Exfig < Formula
  desc "Export colors, typography, icons, and images from Figma to Xcode, Android, Flutter, and Web"
  homepage "https://github.com/DesignPipe/exfig"
  version "4.0.0"
  license "MIT"

  on_macos do
    url "https://github.com/DesignPipe/exfig/releases/download/v#{version}/exfig-macos.zip"
    sha256 "fbec26ddae9930c2e2a75941dbfad7b380c0cf367ecad38a14624a6fe2ae80aa"

    depends_on macos: :sequoia
  end

  on_linux do
    url "https://github.com/DesignPipe/exfig/releases/download/v#{version}/exfig-linux-x64.tar.gz"
    sha256 "4740468066b846d6a4d7b97e6798b8d953d71808a78b1a39b28de18f12ff3af5"
  end

  def install
    # Binary and bundles must be co-located for Bundle.module to find templates
    libexec.install "ExFig" => "exfig"
    libexec.install Dir["exfig_*.bundle"]     # macOS resource bundles
    libexec.install Dir["exfig_*.resources"]  # Linux resource bundles

    # Symlink to bin for PATH access
    bin.install_symlink libexec/"exfig"
  end

  def caveats
    <<~EOS
      Set your Figma Personal Access Token:
        export FIGMA_PERSONAL_TOKEN=your_token_here

      Get your token from: https://www.figma.com/developers/api#access-tokens
    EOS
  end

  test do
    assert_match "exfig", shell_output("#{bin}/exfig --version")
  end
end
