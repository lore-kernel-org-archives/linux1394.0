From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: sysfs/udev support added for raw1394, dv1394 and video1394
Message-ID: <20050204183326.GF21958@conscoop.ottawa.on.ca>
References: <1102564957.6323.7.camel@kino.dennedy.org> <cu07ks$5ee$1@sea.gmane.org>
Mime-Version: 1.0
In-Reply-To: <cu07ks$5ee$1@sea.gmane.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  4 10:34:05 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ian Pilcher <i.pilcher@comcast.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Feb 04, 2005 at 10:25:45AM -0600, Ian Pilcher wrote:
> Dan Dennedy wrote:
> >The sysfs path that lets this happen is /sys/class/ieee1394_protocol/.
> >Our hope is that this will be available in kernel 2.6.10. Be happy!
> 
> Hmm.  It doesn't appear to be in Fedora Core 3's kernel
> 2.6.10-1.760_FC3, which is based on 2.6.10-ac11.  Anyone know if it's
> in the 2.6.11 pre-releases?

It's in -rc3-mm1.  I have produced patches against 2.6.10-ac11:

http://www.modernduck.com/1394-patches/sysfs-2.6.10-ac11-1.patch
http://www.modernduck.com/1394-patches/sysfs-2.6.10-ac11-2.patch
http://www.modernduck.com/1394-patches/sysfs-2.6.10-ac11-3.patch

They also apply to 2.6.10 and should work, but I only compile tested.

Jody

> 
> -- 
> ========================================================================
> Ian Pilcher                                        i.pilcher@comcast.net
> ========================================================================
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



