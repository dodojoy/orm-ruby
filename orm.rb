require 'pg'

class ORM 
  def initialize(dbname)
    @config = {
      host: "localhost",
      port: 5432,
      user: "postgres",
      password: "root",
      dbname: dbname
    }

    @connection = PG.connect(@config)
  end

  def select_all_from(table_name)
    query = "SELECT * FROM #{table_name}"
    result = @connection.exec(query)
    result.map { |item| item.to_h } #converts to hash
  end

  def select_one_from(table_name, id)
    query = "SELECT * FROM #{table_name} WHERE id = #{id}"
    result = @connection.exec(query)
    result.map { |item| item.to_h }
  end

  def insert_into(table_name, name, email)
    query =  "INSERT INTO #{table_name} (name, email) VALUES ($1, $2)"
    result = @connection.exec_params(query, [name, email])
  end 

  def update_one_from(table_name, id, column, new_data)
    query = "UPDATE #{table_name} SET #{column} = ($1) WHERE id = $2"
    result = @connection.exec_params(query, [new_data, id])
  end

  def delete_one_from(table_name, id)
    query = "DELETE FROM #{table_name} WHERE id = #{id}"
    result = @connection.exec(query)
  end
end

orm = ORM.new("orm")