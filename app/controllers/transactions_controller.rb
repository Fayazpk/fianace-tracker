require_relative '../../lib/transaction_list'

class TransactionsController < ApplicationController
  def index
    @transactions = TransactionList.from_cache
  end

  def new
    @transaction = Transaction.new
    @raw_materials = RawMaterial.all
  end

  def create
    @transaction = Transaction.new(transaction_params)
    if @transaction.save
      list = TransactionList.new
      redirect_to transactions_path, notice: "Transaction added."
    else
      render :new, status: :unprocessable_entity
    end
  end
   
  private
  def transaction_params
  params.require(:transaction).permit(:raw_material_id, :amount, :transaction_date)
  end
end
