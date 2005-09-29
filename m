Message-ID: <433C6398.5020305@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: oops in sbp2util_find_command_for_SCpnt
References: <20050929200337.GA22184@suse.de>
In-Reply-To: <20050929200337.GA22184@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 29 15:00:31 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Olaf Hering <olh@suse.de>

Olaf Hering wrote:
> There are several people reporting crashes in
> sbp2util_find_command_for_SCpnt, according to google.
> I got one report here:
> 
> https://bugzilla.novell.com/show_bug.cgi?id=113734
> 
> I dont know about i386 asm, I think ->sbp2_command_orb_inuse is NULL.
> Dies in 249.
> 
> 
> 00000230 <sbp2util_find_command_for_SCpnt>:
>      230:       56                      push   %esi
>      231:       53                      push   %ebx
>      232:       89 d3                   mov    %edx,%ebx
>      234:       9c                      pushf
>      235:       5e                      pop    %esi
>      236:       fa                      cli
>      237:       8d 90 88 00 00 00       lea    0x88(%eax),%edx
>      23d:       8b 80 88 00 00 00       mov    0x88(%eax),%eax
>      243:       39 c2                   cmp    %eax,%edx
>      245:       74 2b                   je     272 <sbp2util_find_command_for_SCpnt+0x42>
>      247:       89 c1                   mov    %eax,%ecx
>      249:       8b 00                   mov    (%eax),%eax
>      24b:       8d 74 26 00             lea    0x0(%esi),%esi

The meta-bugzilla/ meta-list-archive called Google indicates that it may 
happen after sbp2scsi_abort was called, like in your bug 113734. I'll 
take a look at it some time next month.

Perhaps one of the patches that are pending for 2.6.14 may prevent such 
situations already. I could create an equivalent patch for 2.6.13.x if 
desired.
-- 
Stefan Richter
-=====-=-=-= =--= ===-=
http://arcgraph.de/sr/



