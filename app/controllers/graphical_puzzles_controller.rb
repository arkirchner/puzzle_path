class GraphicalPuzzlesController < ApplicationController
  PAGE_SIZE = 25
  before_action :load_published_puzzle, only: %i[show check]
  before_action :load_draft, only: %i[edit update]

  def index
    page = params[:page].to_s.to_i.clamp(1, 100_000)
    published = puzzle_page(GraphicalPuzzle.published, page)
    drafts = puzzle_page(GraphicalPuzzle.drafts, page)

    render locals: {
      page: page, published: published.first(PAGE_SIZE), drafts: drafts.first(PAGE_SIZE),
      more: published.size > PAGE_SIZE || drafts.size > PAGE_SIZE
    }
  end

  def show
    render locals: { board: GraphicalPuzzleBoard.new(@puzzle), arrangement: [], passed: nil }
  end

  def check
    arrangement = params.permit(arrangement: [])[:arrangement] || []
    passed = @puzzle.correct_arrangement?(arrangement)

    if turbo_frame_request?
      render partial: "result", locals: { puzzle: @puzzle, passed: passed }
    else
      render :show, locals: { board: GraphicalPuzzleBoard.new(@puzzle), arrangement: arrangement, passed: passed }
    end
  end

  def new
    @puzzle = GraphicalPuzzle.new
    render :editor
  end

  def edit
    render :editor
  end

  def generate
    @puzzle = params[:id] ? GraphicalPuzzle.drafts.find(params[:id]) : GraphicalPuzzle.new
    description = params.permit(:description)[:description].to_s.strip
    @puzzle.definition = GraphicalPuzzle::Generation.generate(description)
    render :editor, locals: { description: description }
  rescue GraphicalPuzzle::Generation::Error => error
    @puzzle.errors.add(:base, error.message)
    render :editor, status: :unprocessable_content, locals: { description: description }
  end

  def create
    @puzzle = GraphicalPuzzle.new(definition: submitted_definition)
    if @puzzle.save
      redirect_to edit_graphical_puzzle_path(@puzzle), status: :see_other, notice: "Draft saved."
    else
      render :editor, status: :unprocessable_content
    end
  end

  def update
    if params[:intent] == "publish"
      publish
    elsif @puzzle.revise(definition: submitted_definition)
      redirect_to edit_graphical_puzzle_path(@puzzle), status: :see_other, notice: "Draft saved."
    else
      render :editor, status: :unprocessable_content
    end
  end

  private

  def publish
    if @puzzle.publish(definition: submitted_definition)
      redirect_to graphical_puzzle_path(@puzzle), status: :see_other, notice: "Puzzle published."
    else
      render :editor, status: :unprocessable_content
    end
  end

  def load_draft
    @puzzle = GraphicalPuzzle.drafts.find(params[:id])
  end

  def load_published_puzzle
    @puzzle = GraphicalPuzzle.published.find(params[:id])
  end

  def puzzle_page(scope, page)
    scope.order(id: :desc).limit(PAGE_SIZE + 1).offset((page - 1) * PAGE_SIZE).to_a
  end

  def submitted_definition
    definition = params.expect(graphical_puzzle: [ :title, areas: [], shapes: [ [ :name, :kind, :color, :area ] ] ]).to_h
    definition.fetch("shapes", []).each do |shape|
      shape["area"] = Integer(shape["area"].to_s, 10, exception: false)
    end
    definition
  end
end
