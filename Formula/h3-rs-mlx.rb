class H3RsMlx < Formula
  desc "Standalone zero-Python MiniMax-H3 video + audio engine in Rust + Apple Silicon MLX"
  homepage "https://github.com/samaboon/h3-rs-mlx"
  url "https://github.com/samaboon/h3-rs-mlx/releases/download/v0.6.1-mlx.1/h3-rs-v0.6.1-mlx.1-aarch64-apple-darwin.tar.gz"
  version "0.6.1-mlx.1"
  sha256 "15122d3d651b3acc4b91dff8a325bf2e8046d8352c7dcd6336380ebe01a10894"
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
