class H3RsMlx < Formula
  desc "Standalone zero-Python MiniMax-H3 video + audio engine in Rust + Apple Silicon MLX"
  homepage "https://github.com/samaboon/h3-rs-mlx"
  url "https://github.com/samaboon/h3-rs-mlx/releases/download/v0.6.2-mlx.1/h3-rs-v0.6.2-mlx.1-aarch64-apple-darwin.tar.gz"
  version "0.6.2-mlx.1"
  sha256 "75ce4d5fe496aa9a92dbffbeb389bb11106f09133f142fdf7014d1d74dc3d749"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "ffmpeg"

  def install
    bin.install "h3"
    (share/"h3-rs").install "mlx.metallib"
  end

  test do
    assert_match "h3", shell_output("#{bin}/h3 --version")
  end
end
