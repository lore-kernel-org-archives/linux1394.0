From: Olaf Hering <olh@suse.de>
Subject: oops in sbp2util_find_command_for_SCpnt
Message-ID: <20050929200337.GA22184@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 29 13:04:36 2005
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

There are several people reporting crashes in
sbp2util_find_command_for_SCpnt, according to google.
I got one report here:

https://bugzilla.novell.com/show_bug.cgi?id=113734

I dont know about i386 asm, I think ->sbp2_command_orb_inuse is NULL.
Dies in 249.


00000230 <sbp2util_find_command_for_SCpnt>:
     230:       56                      push   %esi
     231:       53                      push   %ebx
     232:       89 d3                   mov    %edx,%ebx
     234:       9c                      pushf
     235:       5e                      pop    %esi
     236:       fa                      cli
     237:       8d 90 88 00 00 00       lea    0x88(%eax),%edx
     23d:       8b 80 88 00 00 00       mov    0x88(%eax),%eax
     243:       39 c2                   cmp    %eax,%edx
     245:       74 2b                   je     272 <sbp2util_find_command_for_SCpnt+0x42>
     247:       89 c1                   mov    %eax,%ecx
     249:       8b 00                   mov    (%eax),%eax
     24b:       8d 74 26 00             lea    0x0(%esi),%esi



-- 
short story of a lazy sysadmin:
 alias appserv=wotan



