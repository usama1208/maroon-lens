Rails.application.routes.draw do
  devise_for :users

  # Routes for the Ai suggestion resource:

  # CREATE
  post("/insert_ai_suggestion", { :controller => "ai_suggestions", :action => "create" })

  # READ
  get("/ai_suggestions", { :controller => "ai_suggestions", :action => "index" })
  get("/ai_suggestions/:path_id", { :controller => "ai_suggestions", :action => "show" })

  # UPDATE
  post("/modify_ai_suggestion/:path_id", { :controller => "ai_suggestions", :action => "update" })

  # DELETE
  get("/delete_ai_suggestion/:path_id", { :controller => "ai_suggestions", :action => "destroy" })

  #------------------------------

  # Routes for the Like resource:

  # CREATE
  post("/insert_like", { :controller => "likes", :action => "create" })

  # READ
  get("/likes", { :controller => "likes", :action => "index" })
  get("/likes/:path_id", { :controller => "likes", :action => "show" })

  # UPDATE
  post("/modify_like/:path_id", { :controller => "likes", :action => "update" })

  # DELETE
  get("/delete_like/:path_id", { :controller => "likes", :action => "destroy" })

  #------------------------------

  # Routes for the Comment resource:

  # CREATE
  post("/insert_comment", { :controller => "comments", :action => "create" })

  # READ
  get("/comments", { :controller => "comments", :action => "index" })
  get("/comments/:path_id", { :controller => "comments", :action => "show" })

  # UPDATE
  post("/modify_comment/:path_id", { :controller => "comments", :action => "update" })

  # DELETE
  get("/delete_comment/:path_id", { :controller => "comments", :action => "destroy" })

  #------------------------------

  # Routes for the Photo resource:

  # CREATE
  post("/insert_photo", { :controller => "photos", :action => "create" })

  # READ
  get("/photos", { :controller => "photos", :action => "index" })
  get("/photos/:path_id", { :controller => "photos", :action => "show" })
  get("/photos/:path_id/edit", { :controller => "photos", :action => "edit" })

  # UPDATE
  post("/modify_photo/:path_id", { :controller => "photos", :action => "update" })

  # DELETE
  get("/delete_photo/:path_id", { :controller => "photos", :action => "destroy" })

  #------------------------------

  # Routes for the Theme resource:

  # CREATE
  post("/insert_theme", { :controller => "themes", :action => "create" })

  # READ
  get("/themes", { :controller => "themes", :action => "index" })
  get("/themes/:path_id", { :controller => "themes", :action => "show" })

  # UPDATE
  post("/modify_theme/:path_id", { :controller => "themes", :action => "update" })

  # DELETE
  get("/delete_theme/:path_id", { :controller => "themes", :action => "destroy" })

  #------------------------------

  # Homepage
  get("/", { :controller => "photos", :action => "index" })

  # My profile routes
  get("/my_profile", { :controller => "users", :action => "my_profile" })
  get("/my_profile/edit", { :controller => "users", :action => "edit_profile" })
  post("/update_my_profile", { :controller => "users", :action => "update_profile" })

  # User search and public profiles
  get("/users", { :controller => "users", :action => "index" })
  get("/users/:path_id", { :controller => "users", :action => "show" })
end
