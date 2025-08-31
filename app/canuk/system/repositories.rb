module Canuk
  module Repositories
    module_function

    def [](repo)
      (@repos ||= {})[repo] ||= const_get(repo.to_s.capitalize).new
    end
  end
end
