# frozen_string_literal: true

class SlotOverrideBeforeRenderComponent < ViewComponent::Base
  renders_one :heading

  def initialize(cms_heading: nil)
    @cms_heading = cms_heading
  end

  def before_render
    # content must be called first to evaluate the render-in block and populate
    # any caller-provided slots, so that the override below takes effect.
    content
    with_heading { @cms_heading } if @cms_heading
  end
end
