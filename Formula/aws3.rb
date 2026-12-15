class Aws3 < Formula
  desc 'Fast command compatible with aws s3'
  homepage 'https://github.com/itchyny/aws3'
  version '0.5.2'

  if OS.mac?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.2/aws3-v0.5.2-aarch64-apple-darwin.zip'
      sha256 'd7430e3ee6d9c2653a242e2513b3070376a0e9d805bf93a2ec7071d4b9dde451'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.2/aws3-v0.5.2-x86_64-apple-darwin.zip'
      sha256 '3fc6142c76538dfdc1920f7618cc5497c2750ce348a8986172b78d0a715c7f31'
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.2/aws3-v0.5.2-aarch64-unknown-linux-musl.zip'
      sha256 'd7ecc9ba6b40ab4b9914734a71623c627d6ce0d54a27dd355381b40a4efada6c'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.2/aws3-v0.5.2-x86_64-unknown-linux-musl.zip'
      sha256 '805efd096363568cb75c2692858ec8d9cf7da7d619c9259b451a5c2c49d49ff2'
    end
  end

  head do
    url 'https://github.com/itchyny/aws3.git', branch: 'main'
    depends_on 'rust' => :build
  end

  def install
    if build.head?
      system 'cargo', 'install', *std_cargo_args
      generate_completions_from_executable(bin/'aws3', 'completion')
    else
      bin.install 'aws3'
      bash_completion.install 'completions/aws3.bash' => 'aws3'
      zsh_completion.install 'completions/_aws3'
      fish_completion.install 'completions/aws3.fish'
    end
  end

  test do
    system "#{bin}/aws3", '--version'
  end
end
