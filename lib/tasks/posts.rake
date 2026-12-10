require "yaml"

namespace :posts do
  desc "Import Markdown posts from db/posts/*.md (upsert by slug). REPLACE=1 deletes posts not in db/posts."
  task import: :environment do
    files = Dir[Rails.root.join("db/posts/*.md")].sort
    abort "No posts found in db/posts" if files.empty?

    slugs = []
    Post.transaction do
      files.each do |file|
        raw = File.read(file)
        match = raw.match(/\A---\s*\n(.*?)\n---\s*\n(.*)\z/m) or abort "Missing frontmatter: #{file}"
        meta = YAML.safe_load(match[1])
        %w[title slug published_at excerpt].each { |k| abort "#{file}: missing #{k}" if meta[k].blank? }

        post = Post.find_or_initialize_by(slug: meta["slug"])
        post.update!(title: meta["title"], excerpt: meta["excerpt"], body: match[2].strip,
                     published_at: Time.zone.parse(meta["published_at"].to_s))
        slugs << post.slug
      end

      if ENV["REPLACE"] == "1"
        removed = Post.where.not(slug: slugs)
        puts "Removing #{removed.count} other post(s): #{removed.pluck(:title).join(', ')}"
        removed.destroy_all
      end
    end
    puts "Imported #{slugs.size} posts. Total posts: #{Post.count}"
  end
end
