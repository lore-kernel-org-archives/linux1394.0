From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: can't compile newest drivers
Message-ID: <NDBBLGIKBJENLAMOLFHGEEAOBFAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1044336314.875.21.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  4 07:28:09 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Dan,
   This was not clear before, and is likely the cause of the problems I had
over the weekend. Thanks for pointing that out.

Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Dennedy
> Sent: Monday, February 03, 2003 9:25 PM
> To: Shawn Ramsey
> Cc: Linux1394dev
> Subject: Re: can't compile newest drivers
>
>
> The subversion trunk is for kernel 2.5.x ONLY. Use the linux-2.4 branch
> if you are using kernel 2.4.
>
> I upated the top of the home page to hopefully make this more clear to
> everyone!
>
> On Mon, 2003-02-03 at 21:03, Shawn Ramsey wrote:
> > If I update the ieee1394 drivers (svn or download a tarball from the
> > website), I am getting this :
> >
> > make[4]: Leaving directory `/usr/src/linux-2.4.19/drivers/ide'
> > make -C ieee1394 fastdep
> > make[4]: Entering directory `/usr/src/linux-2.4.19/drivers/ieee1394'
> > make[4]: *** No rule to make target `fastdep'.  Stop.
> > make[4]: Leaving directory `/usr/src/linux-2.4.19/drivers/ieee1394'
> > make[3]: *** [_sfdep_ieee1394] Error 2
> > make[3]: Leaving directory `/usr/src/linux-2.4.19/drivers'
> > make[2]: *** [fastdep] Error 2
> > make[2]: Leaving directory `/usr/src/linux-2.4.19/drivers'
> > make[1]: *** [_sfdep_drivers] Error 2
> > make[1]: Leaving directory `/usr/src/linux-2.4.19'
> > make: *** [dep-files] Error 2
> > [root@news linux-2.4.19]# cd /usr/src/linux-2.4.19/drivers/ieee1394
> >
> >
> > If I go back to the standard drivers (ones from the kernel release) they
> > compile fine.. I've never had this problem before, i've always
> just updated
> > the drivers, and do a make dep && make modules and it compiles fine. Is
> > there something else I need to do? This is for kernel 2.4.19. Any idea?
>
>
>
>
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>





