From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 1/11] Remove "select NET"
Message-ID: <20050202154657.GA5089@conscoop.ottawa.on.ca>
References: <20050201205435.GZ18202@conscoop.ottawa.on.ca> <10342.1107328514@www14.gmx.net> <1107352283.4368.5.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1107352283.4368.5.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  2 07:52:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Alexander Neundorf <a.neundorf-work@gmx.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, Feb 02, 2005 at 08:51:23AM -0500, Dan Dennedy wrote:

> Yes, I flagged the email to revisit. I did not feel comfortable with
> that change at the time. There were a lot of non-1394 changes in the
> patch too, and I was not sure if we would be affected by not merging
> them into our local trees too.

The only patch I saw was for uClinux 2.4.24:
http://prdownloads.sourceforge.net/ipodlinux/uclinux-2.4.24-ipod2.patch.gz?download
(warning: crappy sourceforge download interface)

AFAICT the drivers/ieee1394 parts of that patch only #ifdef out a few
things if CONFIG_ARCH_IPOD is set.  They aren't useful on their own.

If someone were to produce a good patch that checked CONFIG_PCI
instead (and was against 2.6), I would apply it along with a Kconfig
change.

Jody

> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: IntelliVIEW -- Interactive Reporting
> Tool for open source databases. Create drag-&-drop reports. Save time
> by over 75%! Publish reports on the web. Export to DOC, XLS, RTF, etc.
> Download a FREE copy at http://www.intelliview.com/go/osdn_nl
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



