From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: cycle master
Message-ID: <001d01c28885$c3869440$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <3DCD1957.8080506@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  9 23:00:02 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>, Dan Dennedy <dan@dennedy.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred, in regards to the last proposal in this message, it would be a nice
generalization of the hpsb reset routine to take a node id that is the
intended target of the root holdoff, for the XXX_RESET_FORCE_ROOT flags.
Whatever bus reset logic is eventually implemented, can use this facility.

CHeers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Manfred
> Weihs
> Sent: Saturday, November 09, 2002 6:19 AM
> To: Dan Dennedy
> Cc: Kurt Konolige; Linux1394 devel
> Subject: Re: cycle master
>
>
> Dan Dennedy wrote:
> > ... and kindly
> > request a pcilynx developer (Manfred?) make the small fix to fix it.
>
> OK. Here comes the patch...
> It is a reworked version of Kurt's patch from Oct 23th.
> Unfortunately I cannot do very much testing, because I now have only
> remote (ssh) access to my PC with the attached 1394 network and
> therefore cannot do plug and play (but at least loading the driver and
> doing bus resets works). I will test it more on Monday.
>
> A few comments:
> That bus reset and force_root stuff is not really ohci or pcilynx
> specific, because the phy-link interface is defined in IEEE 1394, not in
> the pcilynx or ohci specification. Therefore the implementations in
> pcilynx.c and ohci.c are very similar. If we make the lowlevel drivers
> export the get_phy_reg and set_phy_reg functions, we could in fact move
> that code from the lowlevel drivers into the core.
> The only main difference is, that -- according to the ohci specification
> -- ohci cards always support the extended (1394a) phy register map.
> Therefore on ohci it is always possible to do short busresets and there
> is no need to fall back to long bus resets.
>
> I think, that if we introduce a function that sets the root hold-off bit
> before initiating the bus reset, then it should also be possible to
> clear the root hold-off bit before initiating the bus reset.
> Therefore I extended enum reset_types. We now can do these types
> of resets:
> LONG_RESET_FORCE_ROOT, SHORT_RESET_FORCE_ROOT: Perform a long/short bus
> reset and set the force_root flag before.
> LONG_RESET_NO_FORCE_ROOT, SHORT_RESET_NO_FORCE_ROOT: Perform a
> long/short bus reset and clear the force_root flag before.
> LONG_RESET, SHORT_RESET: Perform a long/short bus reset without changing
> the force_root flag before.
> And if a short reset is not possible (because of an old 1394-1995 phy),
> I think, we should always automatically fall back to a long reset.
>
> I removed the attempt_root module parameter from ohci1394.c, because, I
> think, if we need that, we should now make that a parameter of the core
> driver.
>
> One weird thing: In the pcilynx driver the function get_phy_reg can
> return an error code, while in the ohci driver that function always
> succeeds. Is this correct? I rather think, that is a bug (some missing
> error checking).
>
> And one last comment: I think, that solution should work, but it is no
> good solution. IMHO the selection of the root is the job of the bus
> manager (or the IRM, if there is no bus manager). Therefore, we should
> check, if we are really responsible for doing that. Then we should not
> always select ourselves for the root but use an algorithm according to
> the 1394 specification. Then we should send a phy configuration packet,
> that makes the selected root set its force_root flag and all other nodes
> clear it. And then we should (depending on wether we are the selected
> node ourselves or not) do a SHORT_RESET_FORCE_ROOT or a
> SHORT_RESET_NO_FORCE_ROOT.
>
> As mentioned above, I was not able to do much testing yet, but I think
> you can safely apply that patch. If I find a bug, you will receive a
> bugfix at the beginning of the next week.
>
> Manfred
>




