component{
 
    // Module Properties
    this.title              = "ThemesLabManager-admin";

    this.entryPoint         = "admin";
    // Model Namespace
    this.modelNamespace     = "admin";
    // CF Mapping
    this.cfmapping          = "admin";
    // Auto-map models
    this.autoMapModels      = true;
    // Module Dependencies That Must Be Loaded First, use internal names or aliases
    this.dependencies       = [ ];
   
 
    /**
    * Configure App
    */
    function configure(){
 
        // SES Routes
        routes = [
            { pattern="/", handler="adminMain", action="index" },
            // Convention Route
            { pattern   = ":handler/:action?" }
        ];

        layoutSettings = {
           defaultLayout = "adminMain"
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