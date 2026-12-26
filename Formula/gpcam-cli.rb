class GpcamCli < Formula
  include Language::Python::Virtualenv

  desc "Unofficial tools for the GoPro cloud"
  homepage "https://github.com/genarocosta/gpcam-cli"
  url "https://github.com/genarocosta/gpcam-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2622d45caa1dad027d4c45cffae4cf618f0fc7884e6f2d8d1e541b285e84dedb"
  license "BSD-3-Clause"

  depends_on "ffmpeg"
  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpcam --version")
    assert_match "upload.concurrency = 3", shell_output("#{bin}/gpcam config")
  end
end
