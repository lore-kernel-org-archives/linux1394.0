Subject: Re: where to start
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <4056AD6E.7000502@btinternet.com>
References: <4056AD6E.7000502@btinternet.com>
Message-Id: <1079548196.849.2.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 10:31:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Maas <jamaas@btinternet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-03-15 at 23:31, Jim Maas wrote:
> I've been following the mailings but am not experienced to solve this 
> problem.
> 
> Is there somewhere I can go to get a list of things to check (newbie 
> here :-(  )   to diagnose why
> my computer will not find an external hard drive connected by 1394?  It 
> works fine via usb 1.1 but would
> prefer speed of 1394.
> 
> hp pavilion ze5200
> Mandrake Community 10.0
> 2.6.3 Kernel I think
> 
> Thanks a bunch for your help and patience.
> 
> Jim
> 

Jim,
   I'm sorry nobody responded to you yet, so I'll try, even though I'm
having similar problems.

   The answer probably changes a bit from distribution to distribution,
and also changes based on what sort of file system goodies you are
running, like possibly devfs or udev or other things. (I don't know...) 

   Anyway, take a look at 'cat /proc/scsi/scsi' to see if the drive is
showing up there. Also try running 'cdrecord -scanbus' and see if it's
getting picked up that way. 

   I think our questions are going to have similar answers.

- Mark




