module Api
  class AuthorsController < ApplicationController
    def show
      author = Author.includes(:books).find(params[:id])
      render json: {
        id: author.id,
        first_name: author.first_name,
        last_name: author.last_name,
        date_of_birth: author.date_of_birth,
        books: author.books.map { |b| { id: b.id, book_title: b.title } }
      }
    end
  end
end
