component {

	/**
	 * Configure the ColdBox App For Production
	 * https://coldbox.ortusbooks.com/getting-started/configuration
	 */
	function configure(){
		/**
		 * --------------------------------------------------------------------------
		 * ColdBox Directives
		 * --------------------------------------------------------------------------
		 * Here you can configure ColdBox for operation. Remember tha these directives below
		 * are for PRODUCTION. If you want different settings for other environments make sure
		 * you create the appropriate functions and define the environment in your .env or
		 * in the `environments` struct.
		 */
		coldbox = {
			// Application Setup
			appName                  : getSystemSetting( "APPNAME", "ThemeslabManager" ),
			eventName                : "event",
			// Development Settings
			reinitPassword           : "",
			reinitKey                : "fwreinit",
			handlersIndexAutoReload  : true,
			// Implicit Events
			defaultEvent             : "",
			requestStartHandler      : "Main.onRequestStart",
			requestEndHandler        : "",
			applicationStartHandler  : "Main.onAppInit",
			applicationEndHandler    : "",
			sessionStartHandler      : "",
			sessionEndHandler        : "",
			missingTemplateHandler   : "",
			// Extension Points
			applicationHelper        : "includes/helpers/ApplicationHelper.cfm",
			viewsHelper              : "",
			modulesExternalLocation  : [],
			viewsExternalLocation    : "",
			layoutsExternalLocation  : "",
			handlersExternalLocation : "",
			requestContextDecorator  : "",
			controllerDecorator      : "",
			// Error/Exception Handling
			invalidHTTPMethodHandler : "",
			exceptionHandler         : "main.onException",
			invalidEventHandler      : "",
			customErrorTemplate      : "",
			// Application Aspects
			handlerCaching           : false,
			eventCaching             : false,
			viewCaching              : false,
			// Will automatically do a mapDirectory() on your `models` for you.
			autoMapModels            : true,
			// Auto converts a json body payload into the RC
			jsonPayloadToRC          : true
		};

		/**
		 * --------------------------------------------------------------------------
		 * Custom Settings
		 * --------------------------------------------------------------------------
		 */
		settings = {};

		/**
		 * --------------------------------------------------------------------------
		 * Environment Detection
		 * --------------------------------------------------------------------------
		 * By default we look in your `.env` file for an `environment` key, if not,
		 * then we look into this structure or if you have a function called `detectEnvironment()`
		 * If you use this setting, then each key is the name of the environment and the value is
		 * the regex patterns to match against cgi.http_host.
		 *
		 * Uncomment to use, but make sure your .env ENVIRONMENT key is also removed.
		 */
		// environments = { development : "localhost,^127\.0\.0\.1" };

		/**
		 * --------------------------------------------------------------------------
		 * Module Loading Directives
		 * --------------------------------------------------------------------------
		 */
		modules = {
			autoReload = true,
			// An array of modules names to load, empty means all of them
			include : [],
			// An array of modules names to NOT load, empty means none
			exclude : []
		};

		/**
		 * --------------------------------------------------------------------------
		 * Application Logging (https://logbox.ortusbooks.com)
		 * --------------------------------------------------------------------------
		 * By Default we log to the console, but you can add many appenders or destinations to log to.
		 * You can also choose the logging level of the root logger, or even the actual appender.
		 */
		logBox = {
			// Define Appenders
			appenders : { coldboxTracer : { class : "coldbox.system.logging.appenders.ConsoleAppender" } },
			// Root Logger
			root      : { levelmax : "INFO", appenders : "*" },
			// Implicit Level Categories
			info      : [ "coldbox.system" ]
		};

		/**
		 * --------------------------------------------------------------------------
		 * Layout Settings
		 * --------------------------------------------------------------------------
		 */
		layoutSettings = { defaultLayout : "", defaultView : "" };

		/**
		 * --------------------------------------------------------------------------
		 * Custom Interception Points
		 * --------------------------------------------------------------------------
		 */
		interceptorSettings = { customInterceptionPoints : [] };

		/**
		 * --------------------------------------------------------------------------
		 * Application Interceptors
		 * --------------------------------------------------------------------------
		 * Remember that the order of declaration is the order they will be registered and fired
		 */
		interceptors = [
			{ class = "interceptors.Authentication" }
		];

		/**
		 * --------------------------------------------------------------------------
		 * Module Settings
		 * --------------------------------------------------------------------------
		 * Each module has it's own configuration structures, so make sure you follow
		 * the module's instructions on settings.
		 *
		 * Each key is the name of the module:
		 *
		 * myModule = {
		 *
		 * }
		 */
		moduleSettings = {
			// Configuring the cbvalidation here
			cbvalidation = {
               manager = "cbValidation.models.ValidationManager",

			   // Global rules
			   sharedConstraints ={
				  // Validation for registeration
				  userRegisteration = {
					 name = {
						required : true ,
						type : "string",
						requiredMessage : "Name can't be empty"
					 },
					 email = {
						required : true,
						type : "email",
						requiredMessage : "Email can't be empty"
					 },
					 password = {
						required : true,
						type : "string",
						min : 3,
						minMessage : "Password should be minimun 3 character long",
						requiredMessage : "Password cannot be empty"
					 },
					 confirmPass = {
						 required : true,
						 sameAs : "password",
						 requiredMessage : "Please confirm your password",
						 sameAsMessage : "Password do not match"
					 }

				  },
				  // Login form validation
				  loginFormValidation = {
                        email = {
						  required=true,
						  type : "email",
						  requiredMessage : "Email can't be empty"
						}, 
						password = {
							required=true,
							type : "string",
						    requiredMessage : "Password can't be empty"
						}
                   },
				  // Create or Upload Ui template validation 
				  createTemplateValidation = {
					 themeName = {
						required : true ,
						type : "string",
						requiredMessage : "Theme-Name can't be empty"
					  },
					  description = {
						required : true ,
						type : "string",
						requiredMessage : "Description can't be empty"
					  },
					   category_id = {
						required : true ,
						type : "numeric",
						requiredMessage : "Please choose a category"
					  },
					  slug = {
						required : true ,
						type : "string",
						regex : "^[a-z0-9]+(?:-[a-z0-9]+)*$",
						requiredMessage : "Slug can't be empty",
						regexMessage : "Slug must be lowercase letters, numbers, and hyphens only. Example: the-wake-game"
					  },
					 tags = {
                        required : true,
                        type     : "string",
						regex    : "^[a-zA-Z0-9]+(,[a-zA-Z0-9]+)*$",
                        regexMessage : "Tags must be comma-separated without spaces or special characters",
                        requiredMessage  : "Tags cannot be empty"
                      },
                    status = {
                        required : true,
                        type     : "numeric",
                        requiredMessage  : "Please select a valid Status"
                    },
                    folderPath = {
                        required : true,
                        type     : "string",
                        requiredMessage  : "Please upload a valid template file"
                    },
                    thumbnail = {
                        required : true,
                        type     : "string",
                        requiredMessage  : "Please upload a valid thumbnail image"
                    }
				  },
				  // Edit template validation
				  editTemplateValidation = {
					 themeName = {
						required : true ,
						type : "string",
						requiredMessage : "Theme-Name can't be empty"
					  },
					  description = {
						required : true ,
						type : "string",
						requiredMessage : "Description can't be empty"
					  },
					  slug = {
						required : true ,
						type : "string",
						requiredMessage : "Slug can't be empty"
					  },
					 tags = {
                        required : true,
                        type     : "string",
						regex    : "^[a-zA-Z0-9]+(,[a-zA-Z0-9]+)*$",
                        regexMessage : "Tags must be comma-separated without spaces or special characters",
                        requiredMessage  : "Tags cannot be empty"
                      }
				  },
				  //  Admin -Login form validation
				  AdminLoginValidation = {
                      email = {
						  required=true,
						  type : "email",
						  requiredMessage : "Email can't be empty"
					  }, 
					  password = {
						  required=true,
						  type : "string",
						  requiredMessage : "Password can't be empty"
					  }
                   },
				  // Notification message validation
				  notificationValidate = {
					 notification = {
						required = true,
						type : "string",
						requiredMessage : "Please send a valid notification"
				     }  
				  },
				  // category creation validation
				  createCategoryValidation = {
					  categoryName = {
					     required : true ,
					     type : "string",
					     requiredMessage : "Category Name can't be empty"
					  },
					  featured = {
                        required : true,
                        type     : "numeric",
                        requiredMessage  : "Please select a valid Featured option"
                      },
                      status = {
                        required : true,
                        type     : "numeric",
                        requiredMessage  : "Please select a valid Status option"
                      }
				  },
				  // Edit Category validation
				  EditCategoryValidation = {
					  categoryName = {
						required : true ,
						type : "string",
						requiredMessage : "Category Name can't be empty"
					  }
				  },
				  // Create new version validation
				  createNewVersion = {
					 themeName = {
						required : true ,
						type : "string",
						requiredMessage : "Theme-Name can't be empty"
					  },
					  description = {
						required : true ,
						type : "string",
						requiredMessage : "Description can't be empty"
					  },
					   category_id = {
						required : true ,
						type : "numeric",
						requiredMessage : "Please choose a category"
					  },
					  slug = {
						required : true ,
						type : "string",
						regex : "^[a-z0-9]+(?:-[a-z0-9]+)*$",
						requiredMessage : "Slug can't be empty",
						regexMessage : "Slug must be lowercase letters, numbers, and hyphens only. Example: the-wake-game"
					  },
					 tags = {
                        required : true,
                        type     : "string",
						regex    : "^[a-zA-Z0-9]+(,[a-zA-Z0-9]+)*$",
                        regexMessage : "Tags must be comma-separated without spaces or special characters",
                        requiredMessage  : "Tags cannot be empty"
                      },
                    status = {
                        required : true,
                        type     : "numeric",
                        requiredMessage  : "Please select a valid Status"
                    },
                    folderPath = {
                        required : true,
                        type     : "string",
                        requiredMessage  : "Please upload a valid template file"
                    },
                    thumbnail = {
                        required : true,
                        type     : "string",
                        requiredMessage  : "Please upload a valid thumbnail image"
                    }
				  },
				//   Clone template validation
				cloneTemplateValidation = {
					 themeName = {
						required : true ,
						type : "string",
						requiredMessage : "Theme-Name can't be empty"
					  },
					  description = {
						required : true ,
						type : "string",
						requiredMessage : "Description can't be empty"
					  },
					   category_id = {
						required : true ,
						type : "numeric",
						requiredMessage : "Please choose a category"
					  },
					  slug = {
						required : true ,
						type : "string",
						regex : "^[a-z0-9]+(?:-[a-z0-9]+)*$",
						requiredMessage : "Slug can't be empty",
						regexMessage : "Slug must be lowercase letters, numbers, and hyphens only. Example: the-wake-game"
					  },
					 tags = {
                        required : true,
                        type     : "string",
						regex    : "^[a-zA-Z0-9]+(,[a-zA-Z0-9]+)*$",
                        regexMessage : "Tags must be comma-separated without spaces or special characters",
                        requiredMessage  : "Tags cannot be empty"
                      },
                    status = {
                        required : true,
                        type     : "numeric",
                        requiredMessage  : "Please select a valid Status"
                    }
				  }
			   }   
			},
			// Configuring the cb-storage here
			cbStorages = {
			   defaults = {
					sessionStorage = true,
					cookieStorage  = true,
					requestStorage = true
				}
            }
		};

		/**
		 * --------------------------------------------------------------------------
		 * Flash Scope Settings
		 * --------------------------------------------------------------------------
		 * The available scopes are : session, client, cluster, ColdBoxCache, or a full instantiation CFC path
		 */
		flash = {
			scope        : "session",
			properties   : {}, // constructor properties for the flash scope implementation
			inflateToRC  : true, // automatically inflate flash data into the RC scope
			inflateToPRC : false, // automatically inflate flash data into the PRC scope
			autoPurge    : true, // automatically purge flash data for you
			autoSave     : true // automatically save flash scopes at end of a request and on relocations.
		};

		/**
		 * --------------------------------------------------------------------------
		 * App Conventions
		 * --------------------------------------------------------------------------
		 */
		conventions = {
			handlersLocation : "handlers",
			viewsLocation    : "views",
			layoutsLocation  : "layouts",
			modelsLocation   : "models",
			eventAction      : "index"
		};
	}

	/**
	 * Development environment
	 */
	function development(){
		// coldbox.customErrorTemplate = "/coldbox/system/exceptions/BugReport.cfm"; // static bug reports
		coldbox.customErrorTemplate = "/coldbox/system/exceptions/Whoops.cfm"; // interactive bug report
	}

}
