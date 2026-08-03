# based on https://distresssignal.org/busting-css-cache-with-jekyll-md5-hash
# https://gist.github.com/BryanSchuetz/2ee8c115096d7dd98f294362f6a667db
module Jekyll
  module CacheBust
    class CacheDigester
      require 'digest/md5'
      require 'pathname'

      @directory_digest_cache = {}

      class << self
        attr_reader :directory_digest_cache
      end

      attr_accessor :file_name, :directory

      def initialize(file_name:, directory: nil)
        self.file_name = file_name
        self.directory = directory
      end

      def digest!
        digest = is_directory? ? directory_digest : Digest::MD5.hexdigest(file_content)
        [file_name, '?', digest].join
      end

      private

      def directory_digest
        target_path = File.join(directory, '**', '*')
        files = Dir[target_path].reject { |file| File.directory?(file) }.sort
        signature = files.map { |file| [file, File.size(file), File.mtime(file).to_f] }
        cached = self.class.directory_digest_cache[directory]

        return cached[:digest] if cached && cached[:signature] == signature

        digest = Digest::MD5.hexdigest(files.map { |file| File.binread(file) }.join)
        self.class.directory_digest_cache[directory] = { signature: signature, digest: digest }
        digest
      end

      def file_content
        local_file_name = file_name.slice((file_name.index('assets/')..-1))
        File.read(local_file_name)
      end

      def is_directory?
        !directory.nil?
      end
    end

    def bust_file_cache(file_name)
      CacheDigester.new(file_name: file_name, directory: nil).digest!
    end

    def bust_css_cache(file_name)
      CacheDigester.new(file_name: file_name, directory: '_sass').digest!
    end
  end
end

Liquid::Template.register_filter(Jekyll::CacheBust)
