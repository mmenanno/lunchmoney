# frozen_string_literal: true

tool :bump do
  def run
    exec("bin/spoom srb bump --from false --to true ;" \
      "bin/spoom srb bump --from true --to strict")
  end
end

tool :verify do
  def run
    exec("bin/spoom srb bump --from false --to true --dry ;" \
      "bin/spoom srb bump --from true --to strict --dry")
  end
end
