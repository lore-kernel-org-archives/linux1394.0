From: Andrew Morton <akpm@osdl.org>
Subject: Re: Firewire not working in 2.6.11.8 kernel
Message-Id: <20050526001734.2c3c140d.akpm@osdl.org>
In-Reply-To: <20050508190916.43a80a3d.ryan.emge@securearchitecture.com>
References: <20050508190916.43a80a3d.ryan.emge@securearchitecture.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 26 00:20:30 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ryan Emge <ryan.emge@securearchitecture.com>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, dennedy@COOLSITE.NET

Ryan Emge <ryan.emge@securearchitecture.com> wrote:
>
> Ben Collins, Dan Kennedy;
> 
> I think I've narrowed it down to this
> 
> ieee1394: unsolicited response packet received - no tlabel match
> 
> Fedora Core 2/kernel 2.6.11.8 (latest stable)
> 
> Firewire Video capture using kino. Neither kino nor dvgrab actually have any video signal coming in.
> 
> I have dvgrab, raw1394, libiec.., libdv, libsamplerate, libavc and of course kino latest tarballs installed. 
> 
> Once i hit the capture button in keno, the terminal where I spawned kino from just fills the screen with this line once again
> 
> "ieee1394: unsolicited response packet received - no tlabel match
> ieee1394: unsolicited response packet received - no tlabel match
> ieee1394: unsolicited response packet received - no tlabel match
> ieee1394: unsolicited response packet received - no tlabel match
> ieee1394: unsolicited response packet received - no tlabel match
> 
> I see a whole list of people with 2.6.x kernels with this problem. I hope there is a fix real soon.
> 

Ryan, is this problem still present in 2.6.12-rc5?

Thanks.



