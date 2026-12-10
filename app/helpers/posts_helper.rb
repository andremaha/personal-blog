module PostsHelper
  # Any outbound link carrying our referral parameter counts as an affiliate link.
  AFFILIATE_PARAM = /[?&]via=andrey\b/

  class Renderer < Redcarpet::Render::HTML
    # Affiliate links must carry rel="sponsored" (Google's link-attribute guidance).
    def link(link, title, content)
      attrs = { href: link }
      attrs[:title] = title if title.present?
      if URI.parse(link.to_s).host.present? && link.to_s.match?(AFFILIATE_PARAM)
        attrs[:rel] = "sponsored noopener"
        attrs[:target] = "_blank"
      end
      ActionController::Base.helpers.content_tag(:a, content.html_safe, attrs)
    rescue URI::InvalidURIError
      ActionController::Base.helpers.content_tag(:a, content.html_safe, href: link)
    end
  end

  def markdown(text)
    renderer = Renderer.new(filter_html: true, hard_wrap: false)
    md = Redcarpet::Markdown.new(renderer, autolink: true, no_intra_emphasis: true,
                                 fenced_code_blocks: true, strikethrough: true, tables: true)
    sanitize(md.render(text.to_s),
             tags: %w[p h2 h3 h4 ul ol li a strong em blockquote code pre hr br del table thead tbody tr th td],
             attributes: %w[href title rel target])
  end

  def affiliate_post?(post)
    post.body.to_s.match?(AFFILIATE_PARAM)
  end
end
