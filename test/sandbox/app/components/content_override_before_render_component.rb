# frozen_string_literal: true

class ContentOverrideBeforeRenderComponent < ViewComponent::Base
  def initialize(cms_content: nil)
    @cms_content = cms_content
  end

  def before_render
    # content must be called first to evaluate the render-in block and set
    # @__vc_content, so that the direct assignment below takes effect.
    content
    @__vc_content = @cms_content if @cms_content
  end
end
