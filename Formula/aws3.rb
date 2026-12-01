class Aws3 < Formula
  desc 'Fast command compatible with aws s3'
  homepage 'https://github.com/itchyny/aws3'
  version '0.5.0'

  if OS.mac?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.0/aws3-v0.5.0-aarch64-apple-darwin.zip'
      sha256 '1fb9dd57bbd10185fa7a10e10306ec1acf00c95c3e134bad95a35a89904b706f'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.0/aws3-v0.5.0-x86_64-apple-darwin.zip'
      sha256 '8837796a90656cd8dc16a2cf0c41ec92cdb75b905d0ece839175ea5f3800fe66'
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.0/aws3-v0.5.0-aarch64-unknown-linux-musl.zip'
      sha256 'ea2c4e51d1852c9e56bca7db110fc6f9ea6a7a89c30135dff8be6732f53ced98'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.0/aws3-v0.5.0-x86_64-unknown-linux-musl.zip'
      sha256 '3cfd2db1ab97f39bdb4f9e630946a85a3e4d306540fb7de66e7c60721749a856'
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
