# Shared Folder Access

**When to use:** When the user gets a "Access denied" messege and needs access to files in different User groups.

**Before you start:** Verify the user's identity (employee ID, manager confirmation, or the company's process).

**Steps:** 
1. Open PowerShell and add the user using this command,
   Add-ADGroupMember -Identity "GG_Sales" -Members "ohaddad"
2. Have the user sign out and back in.
3. Let the user check whether \\DC01\Sales opens or not.
4. Then remove him again with this command,
   Remove-ADGroupMember -Identity "GG_Sales" -Members "ohaddad" -Confirm:$false
   so your lab stays clean.

**Check it worked:** User logs in and can now access file from different User groups.

**Notes:** Group changes only applies to a new login session, so make sure the user logs out and logs back in to see the files.