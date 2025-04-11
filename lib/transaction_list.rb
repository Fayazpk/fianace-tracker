class TransactionList
    class Node
        attr_accessor :transaction, :prev , :next
        def initialize(transaction)
            @transaction = transaction
            @next = nil
            @prev = nil
        end
    end
    def initialize
        @head = nil
        @tail = nil
    end

    def append(transaction)
        node = Node.new(transaction)
        if @head.nil?
            @head = @tail = node
        else
            node.prev = @tail
            @tail.next = node
            @tail = node
        end
        cache_list
    end

    def to_a
        list = []
        current = @head
        while current
            list << current.transaction
            current = current.next
        end
        list
    end

    private

    def cache_list
        Rails.cache.write("transaction_list", to_a,expires_in: 1.hour)
    end
    def self.from_cache
        cached = Rails.cache.read("transaction_list")
        return cached if cached
        list = new
        Transaction.order(transaction_date: :desc).limit(10).each{|t| list.append(t) }
        list.to_a
    end
end