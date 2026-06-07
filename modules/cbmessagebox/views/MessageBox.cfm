<cfsetting enablecfoutputonly=true>
<cfoutput>
<cfif NOT variables.styleOverride>
<style type="text/css">
.cbox_messagebox {
    position: relative;
    padding: 1rem 1.5rem;
    margin-bottom: 1.25rem;
    border: 1px solid transparent;
    border-radius: 5px;
    font-size: 0.95rem;
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif, sans-serif !important;
    line-height: 1.4;
    box-shadow: 0 2px 6px rgba(0,0,0,0.08);
    display: flex;
    align-items: center;
    justify-content: space-between;
}

/* message text */
.cbox_messagebox span {
    flex: 1;
    padding-right: 1rem;
}

/* links inside message */
.cbox_messagebox a {
    color: inherit;
    font-weight: 600;
    text-decoration: underline;
}
.cbox_messagebox a:hover {
    text-decoration: none;
}

/* close button */
.cbox_messagebox .close-btn {
    background: inherit;
    border: none;
    font-size: 1.2rem;
    font-weight: bold;
    color: inherit;
    cursor: pointer;
    line-height: 1;
    padding: 0;
    margin-left: 1rem;
    opacity: 0.7;
    transition: opacity .2s;
}
.cbox_messagebox .close-btn:hover {
    opacity: 1;
}

/* different types */
.cbox_messagebox_success {
    color: ##fff;
    background-color: ##057e19ff;
	border-color: ##fff;
}
.cbox_messagebox_info {
    color: ##fff;
    background-color: ##39a6e6ff;
	border-color: ##fff;
}
.cbox_messagebox_warn {
    color: ##000;
    background-color: ##e9db15ff;
    border-color: ##fff;
}
.cbox_messagebox_error {
    color: ##fff;
    background-color: ##dd1616ff;
    border-color: ##f5c6cb;
}
.cbox_messagebox_dark {
    color: ##fff;
    background-color: ##22272cff;
    border-color: ##fff;
}
.cbox_messagebox_light {
    color: ##383d41;
    background-color: ##f8f9fa;
    border-color: ##d6d8db;
}
</style>
</cfif>

<div class="cbox_messagebox cbox_messagebox_#msgStruct.type#">
    <span>#msgStruct.message#</span>
    <button class="close-btn" onclick="this.parentElement.style.display='none'">&times;</button>
</div>
</cfoutput>
<cfsetting enablecfoutputonly="false">
