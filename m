From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: 2.64+ Firewire sbp2 problem
References: <200406210125.23577.andre@eisenbach.com> <20040621040741.7a07d160.akpm@osdl.org> <200406211659.24495.andre@eisenbach.com>
In-Reply-To: <200406211659.24495.andre@eisenbach.com>
MIME-Version: 1.0
Message-Id: <200406221328.13722.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 04:29:00 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Am Tuesday 22 June 2004 01:59 schrieb Andre Eisenbach:
> Apparently not. I've just finished compiling and testing 2.6.7, 2.6.6,
> 2.6.5, 2.6.4 and 2.6.3.
>
> It works onnly with 2.6.3. All subsequent kernels do not work.

You don't happen to have a multi-drive enclosure, do you? Because it's the 
same for me, in kernels above 2.6.3 my Firewire Disk won't be detected... 
It sounds suspicious, could it be the same error?

Yesterday, I lost all my data on my Firewire drive - mainly because I 
didn't bother recovering it - I suddenly had a lot of sbp2 aborts followed 
by a kernel panic during a copy. When I rebooted the machine, the 
filesystem was not recognized anymore... so something weird happened.

I'll connect the drive to an internal IDE port now to see if it went
by chance defective... which could have caused these sbp2 aborts. If
that's not the case - since the drive is now empty anyway, I could
provide a root shell to my machine if one of the developers wants to
have a closer look at my multi drive enclosure problem. The connection 
would be a bit laggy, though.

Andreas



