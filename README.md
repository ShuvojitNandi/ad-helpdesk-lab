# Active Directory Help Desk Lab

A small Windows domain I built in VirtualBox to practice the kind of
requests a help desk gets every day: password resets, locked accounts,
and folder access.

## What I built
- Windows Server 2022 domain controller (lab.local) with OUs for Sales, IT and HR
- 10+ users and department security groups
- 3 Group Policies: password/lockout policy, mapped drive for Sales, USB storage block
- A Windows 11 client joined to the domain
- A PowerShell script that creates users from a CSV

## Tools
VirtualBox, Windows Server 2022, Windows 11 Enterprise, Active Directory, Group Policy, PowerShell

## Support scenarios
Runbooks for each: [password reset](runbooks/password-reset.md),
[account unlock](runbooks/account-unlock.md),
[shared folder access](runbooks/shared-folder-access.md)

## Problems I ran into
- **CLIENT01 wouldn't boot ("No bootable option").** I'd missed the "press any key to boot from DVD" prompt, so it skipped the ISO. Pressing a key at startup fixed it.
- **DC01 wouldn't start (not enough memory).** I'd given CLIENT01 about 10 GB of RAM, leaving nothing for DC01. Lowering both VMs to 4 GB fixed it.
- **Account wouldn't lock out.** I was typing LAB\liam instead of LAB\lbrooks. A username that doesn't exist can't be locked. Lesson: check the username first.
- **Wrong Group Policy setting.** I opened "Custom Classes: Deny read access" instead of "All Removable Storage classes: Deny all access" and got an error asking for GUIDs.

## Screenshots
![VirtualBox VMs](screenshots/01-virtualbox-vms.png)
![Ous users and groups](screenshots/03-ous-users-groups.png)
![Domain joined](screenshots/05-domain-joined.png)
![CLIENT01 wouldn't boot](screenshots/10-CLIENT01-wouldnt-boot.png)
![Batch create users](screenshots/09-script-run.png) 


## Note
This is a lab. Accounts use a shared starting password, which I would never do in a real environment.
