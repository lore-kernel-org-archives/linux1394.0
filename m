From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] Plug dir leak and initialize data structs
Date: Tue, 17 Jun 2008 15:32:43 -0400
References: <200806171207.47258.jwilson@redhat.com>
	<485806EA.1000600@s5r6.in-berlin.de>
In-Reply-To: <485806EA.1000600@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200806171532.43713.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 17 June 2008 02:48:10 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> ...
>
> > Author: Philippe Troin <phil@fifi.org>
> >
> > Forward-ported to libraw1394 git tree by Jarod Wilson.
> >
> > Signed-off-by: Jarod Wilson <jwilson@redhat.com>
> >
> > --
> >
> >  src/fw-iso.c       |    2 ++
> >  src/fw.c           |   15 ++++++++++++++-
> >  tools/testlibraw.c |    1 +
>
> You can precede the changelog with one or more RFC-2822 header
> look-alikes, e.g. "From: primary author", "Date: original date of
> creation", "Subject: if different from the posting's subject", and
> git-am will take these as input for the commit metadata.

D'oh. I should know this, I've seen that format before. Filed away in the 
memory banks, hopefully to be remembered next time 'round...

> Also, you can use "---" as delimiter between changelog and throw-away
> data (diffstat and patch handling instructions).  Otherwise git-am will
> include everything until the first "diff --foo..." or index line into
> the changelog.

Ah, I hadn't noticed it was a triple-dash, not a double-dash. Noted.

> BTW, there was a line wrap in the patch.  Or it was just me being too
> stupid to save it properly.

Still befuddled as to how that managed to sneak in. I swear I unchecked 
wordwrap, and the patch file I inserted definitely doesn't have the line 
wrap. I blame kmail!

> Otherwise:  Almost perfect.  This gets kino going for me too.
>
> At least one crash remains though.  When I click on a preview picture in
>   the timeline window, I get
>
> Time line scene 1
>
>  >> Starting Editor
>  >>
>  >>> iec61883Writer::iec61883Writer port 1 channel 63
>  >>
>  >> Trying XVideo at 720x576
>  >>
>  >>> XvQueryAdaptors count: 2
>  >>> Xv: Intel(R) Textured Video: ports 81 - 96
>  >>> formats supported: 5
>  >>>     0x32595559 (YUY2) packed
>  >>>     0x32315659 (YV12) planar
>  >>>     0x30323449 (I420) planar
>  >>>     0x59565955 (UYVY) packed
>  >>>     0x434d5658 (XVMC) planar
>  >>> 0: XV_IMAGE, 1920x1088 rate = 1/1
>
> kino: ieee1394io.cc:1416: bool iec61883Writer::Open(bool): Assertion
> `m_handle == 0' failed.
> Aborted

Is this with cvs kino and/or with any of the additional patches Philippe 
posted to the kino-dev list earlier today?


-- 
Jarod Wilson
jwilson@redhat.com



