component accessors="true" output="true"{
    
    function init() {
        return this;
    }

   // Show all themes
   function showThemes() returnType="any"{
     try
     {
        var showThemesQuery = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.version, t.labStatus, t.created_at, t.category_id, c.categoryName, t.userId, r.name AS userName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id
        LEFT JOIN register r ON t.userId = r.id
        ORDER BY t.id");
        return showThemesQuery;
      }
     catch(any e) 
     { 
        throw(message =e.message, detail = e.detail, type ="DB.TemplateListQueryError");
     }
   }

   // Show unassigned template notifications
   function showUnassignedTemplates() returnType="any"{
      try{
         unAssignedTemplates = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.version, t.labStatus, t.created_at, t.category_id, c.categoryName, t.userId, r.name AS userName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id
        LEFT JOIN register r ON t.userId = r.id
        WHERE labStatus = 0
        ORDER BY t.id",[]);

        return unAssignedTemplates ;
      }
      catch(any e){
         writedump(e); abort;
      }
   }

   // Show Approved template notifications
   function showApprovedTemplates() returnType="any"{
      try{
        approvedTemplates = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.version, t.labStatus, t.created_at, t.category_id, c.categoryName, t.userId, r.name AS userName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id
        LEFT JOIN register r ON t.userId = r.id
        WHERE t.labStatus = 1 AND t.status = 1
        ORDER BY t.id",[]);

        return approvedTemplates ;
      }
      catch(any e){
         writedump(e); abort;
      }
   }

   // Show inactive template notifications
   function showInactiveTemplates() returnType="any"{
      try{
         inactiveTemplates = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.version, t.labStatus, t.created_at, t.category_id, c.categoryName, t.userId, r.name AS userName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id
        LEFT JOIN register r ON t.userId = r.id
        WHERE t.status = 0
        ORDER BY t.id",[]);

        return inactiveTemplates ;
      }
      catch(any e){
         writedump(e); abort;
      }
   }

   // Show inactive template notifications
   function showRejectedTemplates() returnType="any"{
      try{
         rejectedTemplates = queryExecute("SELECT t.id,
        t.themeName, t.slug, t.tags, t.description, t.folderPath, t.thumbnail, t.status, t.version, t.labStatus, t.created_at, t.category_id, c.categoryName, t.userId, r.name AS userName FROM themes t
        LEFT JOIN category c ON t.category_id = c.id
        LEFT JOIN register r ON t.userId = r.id
        WHERE labStatus = 2
        ORDER BY t.id",[]);

        return rejectedTemplates ;
      }
      catch(any e){
         writedump(e); abort;
      }
   }

   // Optimize later -- if i can achieve both using single query 
   

   // All registered users whether the have created a template or not
   function showAllUsers() returnType="any"{
      allUsersQry = queryExecute("SELECT r.id, r.name, r.email,
      COUNT(t.id) AS totalTemplates,
      COALESCE(GROUP_CONCAT(t.themeName SEPARATOR ', '), 'No themes created yet') AS templateNames
      FROM register r
      LEFT JOIN themes t 
      ON r.id = t.userId
      GROUP BY r.id, r.name, r.email
      ORDER BY r.id;",[]);

      return allUsersQry ;
   }

   // All Active users alongwith template details--- 
   function showActiveUsers() returnType="any"{
      activeUsersQry = queryExecute("SELECT r.id, r.name, r.email,
         COUNT(t.id) AS totalTemplates,
         GROUP_CONCAT(t.themeName SEPARATOR ', ') AS templateNames
         FROM register r
         INNER JOIN themes t 
         ON r.id = t.userId
         GROUP BY r.id, r.name, r.email
         HAVING COUNT(t.id) > 0
         ORDER BY r.id",[]);

      return activeUsersQry ;
   }
    
}