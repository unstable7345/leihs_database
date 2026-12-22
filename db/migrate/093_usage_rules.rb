class UsageRules < ActiveRecord::Migration[7.2]
  # The usage rules every person has to accept before using borrow. They are
  # edited in the admin settings; without a text nobody is asked anything.
  #
  # Each acceptance keeps the text that was accepted, so there is a record of
  # what everyone agreed to, and a new text is asked again to everyone.

  def up
    execute <<~SQL
      ALTER TABLE settings ADD COLUMN usage_rules text;

      CREATE TABLE usage_rules_acceptances (
        id uuid DEFAULT uuid_generate_v4() PRIMARY KEY,
        user_id uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
        rules text NOT NULL,
        created_at timestamp with time zone DEFAULT now() NOT NULL
      );

      CREATE UNIQUE INDEX idx_usage_rules_acceptances_user_rules
        ON usage_rules_acceptances (user_id, md5(rules));
    SQL
  end

  def down
    execute <<~SQL
      DROP TABLE usage_rules_acceptances;
      ALTER TABLE settings DROP COLUMN usage_rules;
    SQL
  end
end
