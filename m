Message-ID: <20040301225323.12070.qmail@web60301.mail.yahoo.com>
From: Girish Wadhwani <gwadh@yahoo.com>
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
In-Reply-To: <4043A2A5.8030500@bitplanet.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 15:06:22 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?unknown-8bit?q?Kristian=5FH=F8gsberg?= <krh@bitplanet.net>, Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

I have a M-audio firewire 410 that I am trying to get
working on Linux. So yes, there is audio gear out
there and there are people interested in getting them
working with Linux.

I am working on libiec61883. Groking the standards
ATM. 

The firewire 410 has a BridgeCo 1394 chip that has a
IEC 61883 framer. I am hoping that I can get it
working 
when I have libiec61883. A problem I have run into is 
that the device needs firmware which is downloaded to
it by the Windows 
drivers.

Cheers,
Girish 



--- Kristian_Høgsberg <krh@bitplanet.net> wrote:
> Ben Collins wrote:
> > On Mon, Mar 01, 2004 at 09:29:57PM +0100, Kristian
> H?gsberg wrote:
> > 
> >>Ben Collins wrote:
> >>
> >>>On Mon, Mar 01, 2004 at 08:32:19PM +0100,
> Kristian H?gsberg wrote:
> >>>
> >>>
> >>>>Ben Collins wrote:
> >>>>
> >>>>
> >>>>>Anyone using these drivers willing to make the
> changes to support the
> >>>>>rawiso code (iso.c) as opposed to directly
> accessing OHCI? This would
> >>>>>decouple these drivers from OHCI1394 and would
> make them more portable
> >>>>>for new adapters (or adapters on embedded
> systems).
> >>>>
> >>>>As for amdtp, I would rather just remove it (and
> cmp.o with it) instead 
> >>>>of rewriting it.  It has problems with keeping
> transmission going across 
> >>>>bus-resets, and with the new raw1394 iso api,
> the whole thing would be 
> >>>>better of as a userspace library (e.g.
> libiec61883).
> >>>>
> >>>>I dont think there ever was many users of this
> driver anyway :/
> >>>
> >>>Is userspace done and ready for use?
> >>
> >>Not that I know of... there was talk about a
> libiec61883 earlier, but 
> >>nothing has happened there.  Do you want a
> userspace replacement before 
> >>removing the driver?
> > 
> > Definitely.
> 
> OK, that's your call of course, but during the two
> year the driver has 
> been in the kernel, I think there has been maybe a
> total of 5 mails with 
> questions about it.  Also, there is hardly any
> IEEE1394 audio hardware 
> available, unlike the market you have around
> DV-equipment.
> 
> Krisitian
> 
> 
>
-------------------------------------------------------
> SF.Net is sponsored by: Speed Start Your Linux Apps
> Now.
> Build and deploy apps & Web services for Linux with
> a free DVD software kit from IBM. Click Now!
>
http://ads.osdn.com/?ad_id=1356&alloc_id=3438&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


__________________________________
Do you Yahoo!?
Get better spam protection with Yahoo! Mail.
http://antispam.yahoo.com/tools



