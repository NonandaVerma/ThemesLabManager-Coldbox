component{
 
    // Module Properties
    this.title              = "ThemesLabManager-User";

    this.entryPoint         = "user";
    // Model Namespace
    this.modelNamespace     = "user";
    // CF Mapping
    this.cfmapping          = "user";
    // Auto-map models
    this.autoMapModels      = true;
    // Module Dependencies That Must Be Loaded First, use internal names or aliases
    this.dependencies       = [ ];
   
    // this.applicationHelper = [
    //     "/includes/helpers/ApplicationHelper.cfm"
    // ]; --- how to use helpers --- ask sir
 
    /**
    * Configure App
    */
    function configure(){
 
        // SES Routes
        routes = [
            { pattern="/", handler="userMain", action="index" },
            // Convention Route
            { pattern   = ":handler/:action?" }
        ];

        layoutSettings = {
           defaultLayout = "userMain"
        };

        // Map BaseService globally
        // binder.map("BaseService@admin").to("admin.models.base.BaseService");
    }
 
    /**
    * Fired when the module is registered and activated.
    */
    function onLoad(){
       
    }
 
    /**
    * Fired when the module is unregistered and unloaded
    */
    function onUnload(){
    }
 
 
 
}