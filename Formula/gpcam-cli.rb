class GpcamCli < Formula
  include Language::Python::Virtualenv

  desc "Unofficial tools for the GoPro cloud"
  homepage "https://github.com/genarocosta/gpcam-cli"
  url "https://github.com/genarocosta/gpcam-cli/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "aa1bafb623ac7bc18227a476fa737f3791319b48cf1d7593361f2cfda9f407a6"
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
