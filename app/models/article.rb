class Article < ApplicationRecord
  belongs_to :author
  has_many :comments

  def self.all_names
    pluck(:name)
  end

  def self.five_longest_article_names
    order(name: :desc).limit(5).pluck(:name)
  end

  def self.articles_with_names_less_than_20_char
    where("LENGTH(name) < 20")
  end
end
