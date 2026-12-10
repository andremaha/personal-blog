xml.instruct! :xml, version: "1.0", encoding: "UTF-8"
xml.urlset xmlns: "http://www.sitemaps.org/schemas/sitemap/0.9" do
  xml.url do
    xml.loc root_url
    xml.lastmod @posts.first&.updated_at&.to_date&.iso8601 if @posts.any?
  end
  @posts.each do |post|
    xml.url do
      xml.loc post_url(slug: post.slug)
      xml.lastmod post.updated_at.to_date.iso8601
    end
  end
end
