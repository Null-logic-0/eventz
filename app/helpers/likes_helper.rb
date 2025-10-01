module LikesHelper

	def toggle_like(event, like)
		if like
			button_to "Unlike", event_like_path(event, like),
			          method: :delete
		else
			button_to "⭐️ like", event_likes_path(event)
		end
	end
end
