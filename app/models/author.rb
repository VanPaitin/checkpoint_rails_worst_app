class Author < ApplicationRecord
  has_many :articles

  self.per_page = 100
  def self.generate_authors(count = 1000)
    FactoryBot.create_list(:author_with_articles, count)
  end

  def self.most_prolific_writer
    joins(:articles).group("authors.id").order("COUNT(author_id) DESC").first
  end

  def self.with_most_upvoted_article
    joins(:articles).where.not(articles: { upvotes: nil }).order(articles: { upvotes: :desc }).first.name
  end
end
