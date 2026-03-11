class Oc < Formula
  desc "Fast, fuzzy session picker for opencode"
  homepage "https://github.com/sunipan/oc"
  url "https://github.com/sunipan/oc/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8d3834480efe7189c88974ebc22c3801bdbb4690ad865819e81f4a0f354b3cf9"
  license "MIT"

  depends_on "fzf"

  def install
    bin.install "oc"
  end

  test do
    assert_match "fuzzy-search opencode sessions", shell_output("#{bin}/oc --help")
  end
end
