class GpcamCli < Formula
  include Language::Python::Virtualenv

  desc "Unofficial tools for the GoPro cloud"
  homepage "https://github.com/genarocosta/gpcam-cli"
  url "https://github.com/genarocosta/gpcam-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1e87f25466595c42d1acbeb902362f1c0b58bc0e43a9e56fc50e3d337070d00c"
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
